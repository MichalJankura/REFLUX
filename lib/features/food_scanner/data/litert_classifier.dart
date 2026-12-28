import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_litert/native.dart';

import '../domain/food_recognition.dart';
import '../domain/model_package.dart';
import '../domain/prediction_decoder.dart';
import 'image_preprocessor.dart';
import 'model_source.dart';

/// Synchronous LiteRT inference. Lives in a background isolate, see
/// `LiteRTFoodRecognitionService`.
class LiteRTClassifier {
  LiteRTClassifier._(this.metadata, this.dishes, this._interpreter, this._delegate, this.backend);

  final ModelMetadata metadata;
  final List<DishLabel> dishes;
  final InferenceBackend backend;
  final Interpreter _interpreter;
  final Delegate? _delegate;

  /// Verifies the files, then takes the fastest backend that computes
  /// correctly. Throws [ModelException] when none does.
  factory LiteRTClassifier.load(
    ModelFiles files, {
    List<InferenceBackend> backends = InferenceBackend.values,
  }) {
    final metadata = ModelMetadata.parse(files.metadata);
    void verify(List<int> bytes, String expected, String what) {
      if (sha256.convert(bytes).toString() != expected) {
        throw ModelException('Súbor modelu rozpoznávania je poškodený.', cause: what);
      }
    }

    verify(files.model, metadata.modelSha256, metadata.modelFile);
    verify(utf8.encode(files.labels), metadata.labelsSha256, metadata.labelsFile);
    final dishes = DishLabel.parseAll(files.labels, metadata);

    Object? lastError;
    for (final backend in backends) {
      LiteRTClassifier? candidate;
      try {
        candidate = LiteRTClassifier._create(files.model, metadata, dishes, backend);
        candidate._checkTensors();
        final pattern =
            ImagePreprocessor.selfTestPattern(metadata.inputWidth, metadata.inputHeight);
        // Starting without an error does not prove the numbers are right.
        if (metadata.selfTest.accepts(candidate.run(pattern))) return candidate;
        lastError = 'self test failed on ${backend.name}';
        candidate.close();
      } catch (e) {
        candidate?.close();
        lastError = e;
      }
    }
    if (lastError is ModelException) throw lastError;
    throw ModelException('Model rozpoznávania sa na tomto zariadení nedá spustiť.',
        cause: lastError);
  }

  factory LiteRTClassifier._create(
    Uint8List model,
    ModelMetadata metadata,
    List<DishLabel> dishes,
    InferenceBackend backend,
  ) {
    // One core stays free for the interface.
    final threads = max(1, min(4, Platform.numberOfProcessors - 1));
    final options = InterpreterOptions()..threads = threads;
    Delegate? delegate;
    try {
      if (backend == InferenceBackend.xnnpack) {
        delegate = XNNPackDelegate(options: XNNPackDelegateOptions(numThreads: threads));
        options.addDelegate(delegate);
      }
      final interpreter = Interpreter.fromBuffer(model, options: options);
      final active = interpreter.hasActiveDelegate ? InferenceBackend.xnnpack : InferenceBackend.cpu;
      return LiteRTClassifier._(metadata, dishes, interpreter, delegate, active);
    } catch (_) {
      delegate?.delete();
      rethrow;
    } finally {
      options.delete();
    }
  }

  void _checkTensors() {
    final inputs = _interpreter.getInputTensors();
    final outputs = _interpreter.getOutputTensors();
    bool shape(List<int> actual, List<int> expected) =>
        actual.length == expected.length &&
        [for (var i = 0; i < actual.length; i++) actual[i] == expected[i]].every((ok) => ok);
    final m = metadata;
    final fits = inputs.length == 1 &&
        outputs.length == 1 &&
        shape(inputs.single.shape, [1, m.inputHeight, m.inputWidth, 3]) &&
        shape(outputs.single.shape, [1, m.classCount]) &&
        inputs.single.type.name == m.inputType &&
        outputs.single.type.name == m.outputType &&
        (m.outputType != 'uint8' ||
            (outputs.single.params.zeroPoint == m.outputZeroPoint &&
                (outputs.single.params.scale - m.outputScale).abs() < 1e-6));
    if (!fits) {
      throw ModelException(
        'Model rozpoznávania nezodpovedá svojmu popisu.',
        cause: '${inputs.map((t) => '${t.type} ${t.shape}')} -> '
            '${outputs.map((t) => '${t.type} ${t.shape}')}',
      );
    }
  }

  /// Class probabilities for RGB bytes of the input size.
  Float64List run(Uint8List rgb) {
    _interpreter.getInputTensor(0).data = metadata.inputType == 'uint8'
        ? rgb
        : Float32List.fromList([for (final v in rgb) v.toDouble()]).buffer.asUint8List();
    _interpreter.invoke();
    return PredictionDecoder.probabilities(_interpreter.getOutputTensor(0).data, metadata);
  }

  FoodRecognitionResult recognize(String imagePath) {
    final total = Stopwatch()..start();
    final part = Stopwatch()..start();
    Duration lap() {
      final time = part.elapsed;
      part.reset();
      return time;
    }

    final Uint8List bytes;
    try {
      bytes = File(imagePath).readAsBytesSync();
    } on FileSystemException catch (e) {
      throw RecognitionException('Fotografiu sa nepodarilo načítať.', cause: e);
    }
    final image = ImagePreprocessor.decode(bytes);
    final decoding = lap();
    final input = ImagePreprocessor.toInput(image, metadata);
    final preprocessing = lap();
    final probabilities = run(input);
    final inference = lap();
    final predictions = PredictionDecoder.top(probabilities, dishes, metadata.topK);
    return FoodRecognitionResult(
      modelId: metadata.modelId,
      modelVersion: metadata.modelVersion,
      imagePath: imagePath,
      predictions: predictions,
      certainty: PredictionDecoder.certainty(predictions, metadata),
      processingTime: total.elapsed,
      analyzedAt: DateTime.now(),
      timings: RecognitionTimings(
        decoding: decoding,
        preprocessing: preprocessing,
        inference: inference,
      ),
    );
  }

  void close() {
    // The interpreter uses the delegate until it is gone.
    _interpreter.close();
    _delegate?.delete();
  }
}
