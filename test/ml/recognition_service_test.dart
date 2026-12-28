import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reflux_diary/features/food_scanner/data/image_preprocessor.dart';
import 'package:reflux_diary/features/food_scanner/data/litert_classifier.dart';
import 'package:reflux_diary/features/food_scanner/data/litert_food_recognition_service.dart';
import 'package:reflux_diary/features/food_scanner/data/mock_food_recognition_service.dart';
import 'package:reflux_diary/features/food_scanner/data/model_source.dart';
import 'package:reflux_diary/features/food_scanner/domain/food_recognition.dart';

import '../support/model.dart';

/// Runs the shipped model with the real LiteRT runtime.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const plate = 'test/fixtures/recognition/plate.png';
  final services = <LiteRTFoodRecognitionService>[];

  LiteRTFoodRecognitionService service({
    ModelSource? source,
    Duration idle = const Duration(minutes: 1),
    List<InferenceBackend> backends = InferenceBackend.values,
  }) {
    final s = LiteRTFoodRecognitionService(
      source: source ?? FileModelSource(),
      idleTimeout: idle,
      backends: backends,
    );
    services.add(s);
    return s;
  }

  tearDown(() async {
    for (final s in services) {
      await s.dispose();
    }
    services.clear();
  });

  Matcher modelError(String part) =>
      throwsA(isA<ModelException>().having((e) => e.message, 'message', contains(part)));

  test('loads from the app assets and reports its state', () async {
    final s = service(source: const AssetModelSource());
    expect((await s.getModelStatus()).availability, ModelAvailability.notLoaded);
    await s.initialize();
    final status = await s.getModelStatus();
    expect(status.availability, ModelAvailability.ready);
    expect(status.isSimulated, isFalse);
    expect(status.backend, InferenceBackend.xnnpack);
    expect(status.modelId, 'food_classifier_v1');
    expect(status.dishCount, greaterThan(1000));
    expect(status.initializationTime, greaterThan(Duration.zero));
  });

  test('gives the same dishes as the Python reference', () async {
    final parity = jsonDecode(
      File('test/fixtures/recognition/parity.json').readAsStringSync(),
    ) as Map<String, Object?>;
    expect(parity['model_sha256'], testMetadata().modelSha256);
    final expected = ((parity['cases']! as List).first as Map)['top'] as List;
    final s = service();
    final result = await s.recognizeFood(plate);
    expect(result.predictions, hasLength(5));
    for (final (i, p) in result.predictions.indexed) {
      expect(p.rank, i + 1);
    }
    expect(result.predictions.first.foodId, (expected.first as Map)['id']);
    expect(
      result.predictions.first.confidence,
      closeTo((expected.first as Map)['confidence'] as num, 0.02),
    );
    expect(result.imagePath, plate);
    expect(result.modelVersion, '1.0.0');
    expect(result.isSimulated, isFalse);
    expect(result.processingTime, greaterThan(Duration.zero));
  });

  test('XNNPACK agrees with the plain kernels', () {
    final files = ModelFiles(
      metadata: File('$modelDirectory/metadata.json').readAsStringSync(),
      labels: File('$modelDirectory/labels.json').readAsStringSync(),
      model: File('$modelDirectory/model.tflite').readAsBytesSync(),
    );
    final fast = LiteRTClassifier.load(files);
    final plain = LiteRTClassifier.load(files, backends: const [InferenceBackend.cpu]);
    addTearDown(fast.close);
    addTearDown(plain.close);
    expect(fast.backend, InferenceBackend.xnnpack);
    expect(plain.backend, InferenceBackend.cpu);
    final input = ImagePreprocessor.toInput(
      ImagePreprocessor.decode(File(plate).readAsBytesSync()),
      fast.metadata,
    );
    final a = fast.run(input);
    final b = plain.run(input);
    for (var i = 0; i < a.length; i++) {
      expect(a[i], closeTo(b[i], 0.02), reason: 'class $i');
    }
    // The same input again gives the same answer: no state is left behind.
    expect(fast.run(input), a);
  });

  test('a backend that computes something else is not used', () async {
    // The same failure as an accelerator with wrong results.
    final s = service(
      source: FileModelSource(
        metadata: changedMetadata(
          (m) => (m['self_test']! as Map)['probabilities'] = [0.9, 0.05, 0.01],
        ),
      ),
    );
    await expectLater(s.initialize(), modelError('nedá spustiť'));
  });

  group('a model problem is reported, never replaced by invented results', () {
    final damaged = File('$modelDirectory/model.tflite').readAsBytesSync();
    damaged[damaged.length ~/ 2] ^= 0xff;
    final garbage = Uint8List.fromList(List.filled(4096, 7));
    final cases = <String, (ModelSource, String)>{
      'missing': (AssetModelSource(directory: 'assets/ml/nie_je', bundle: rootBundle), 'chýba'),
      'damaged model': (FileModelSource(model: damaged), 'poškodený'),
      'damaged labels': (FileModelSource(labels: '{}'), 'poškodený'),
      'newer metadata': (
        FileModelSource(metadata: changedMetadata((m) => m['schema_version'] = 9)),
        'nie je určený'
      ),
      'other input size': (
        FileModelSource(metadata: changedMetadata((m) => m['input_width'] = 224)),
        'nezodpovedá'
      ),
      'other output': (
        FileModelSource(
          metadata: changedMetadata((m) => m['output_quantization'] = [0.5, 0]),
        ),
        'nezodpovedá'
      ),
      'not a model at all': (
        FileModelSource(
          model: garbage,
          metadata: changedMetadata((m) => m['model_sha256'] = sha256.convert(garbage).toString()),
        ),
        'nedá spustiť'
      ),
    };
    for (final MapEntry(key: name, value: (source, message)) in cases.entries) {
      test(name, () async {
        final s = service(source: source);
        await expectLater(s.recognizeFood(plate), modelError(message));
        final status = await s.getModelStatus();
        expect(status.availability, ModelAvailability.failed);
        expect(status.error, isA<ModelException>());
      });
    }
  });

  test('a failed start can be repeated', () async {
    final source = _FlakySource();
    final s = service(source: source);
    await expectLater(s.initialize(), throwsA(isA<ModelException>()));
    await s.initialize();
    expect((await s.getModelStatus()).availability, ModelAvailability.ready);
  });

  test('bad pictures fail alone, the model stays ready', () async {
    final dir = await Directory.systemTemp.createTemp('reflux_ml');
    addTearDown(() => dir.delete(recursive: true));
    final text = File('${dir.path}/a.jpg')..writeAsStringSync('text');
    final s = service();
    await expectLater(s.recognizeFood(text.path), throwsA(isA<RecognitionException>()));
    await expectLater(
      s.recognizeFood('${dir.path}/chyba.jpg'),
      throwsA(isA<RecognitionException>()),
    );
    expect((await s.recognizeFood(plate)).predictions, isNotEmpty);
  });

  test('the model is loaded once for parallel requests', () async {
    final source = FileModelSource();
    final s = service(source: source);
    final results = await Future.wait([for (var i = 0; i < 4; i++) s.recognizeFood(plate)]);
    expect(source.loads, 1);
    expect({for (final r in results) r.predictions.first.foodId}, hasLength(1));
  });

  test('memory is released when idle and the model comes back on demand', () async {
    final source = FileModelSource();
    final s = service(source: source, idle: const Duration(milliseconds: 100));
    await s.recognizeFood(plate);
    await Future<void>.delayed(const Duration(milliseconds: 400));
    expect((await s.getModelStatus()).availability, ModelAvailability.notLoaded);
    expect((await s.recognizeFood(plate)).predictions, isNotEmpty);
    expect(source.loads, 2);
  });

  test('closing during a recognition ends it with an error', () async {
    final s = service();
    await s.initialize();
    final running = s.recognizeFood(plate);
    final check = expectLater(running, throwsA(isA<RecognitionException>()));
    await Future<void>.delayed(Duration.zero);
    await s.dispose();
    await check;
  });

  test('the development stand-in always says what it is', () async {
    final mock = MockFoodRecognitionService();
    expect((await mock.recognizeFood(plate)).isSimulated, isTrue);
    expect((await mock.getModelStatus()).isSimulated, isTrue);
  });
}

class _FlakySource extends FileModelSource {
  @override
  Future<ModelFiles> load() async {
    if (loads == 0) {
      loads++;
      throw const ModelException('Dočasná chyba.');
    }
    return super.load();
  }
}
