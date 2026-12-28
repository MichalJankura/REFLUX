import 'dart:async';
import 'dart:isolate';

import '../../../core/errors/app_exception.dart';
import '../domain/food_recognition.dart';
import 'litert_classifier.dart';
import 'model_source.dart';

/// Real on-device recognition with LiteRT.
///
/// Decoding, scaling and inference run in one background isolate that keeps
/// the model loaded, so the interface never waits. After [idleTimeout]
/// without a photo the isolate ends and its memory is returned.
class LiteRTFoodRecognitionService implements FoodRecognitionService {
  LiteRTFoodRecognitionService({
    this.source = const AssetModelSource(),
    this.idleTimeout = const Duration(minutes: 3),
    this.recognitionTimeout = const Duration(seconds: 30),
    this.backends = InferenceBackend.values,
  });

  final ModelSource source;
  final Duration idleTimeout;
  final Duration recognitionTimeout;
  final List<InferenceBackend> backends;

  Future<_Worker>? _worker;
  Timer? _idle;
  int _running = 0;
  ModelStatus _status = const ModelStatus(availability: ModelAvailability.notLoaded);

  @override
  Future<ModelStatus> getModelStatus() async => _status;

  @override
  Future<void> initialize() async {
    await _ensureWorker();
    _restartIdleTimer();
  }

  Future<_Worker> _ensureWorker() async {
    final current = _worker;
    if (current == null) return _startWorker();
    final worker = await current;
    // It may have crashed while nobody was asking.
    if (!worker.hasEnded) return worker;
    if (identical(_worker, current)) _worker = null;
    return _ensureWorker();
  }

  Future<_Worker> _startWorker() {
    _status = const ModelStatus(availability: ModelAvailability.loading);
    late final Future<_Worker> starting;
    starting = _start().then((worker) {
      if (identical(_worker, starting)) _status = worker.status;
      return worker;
    }, onError: (Object e, StackTrace s) {
      final error = e is AppException
          ? e
          : ModelException('Model rozpoznávania sa nepodarilo spustiť.', cause: e);
      if (identical(_worker, starting)) {
        // Cleared, so the next attempt starts from scratch.
        _worker = null;
        _status = ModelStatus(availability: ModelAvailability.failed, error: error);
      }
      Error.throwWithStackTrace(error, s);
    });
    return _worker = starting;
  }

  Future<_Worker> _start() async {
    final watch = Stopwatch()..start();
    final files = await source.load();
    return _Worker.spawn(files, backends, watch);
  }

  @override
  Future<FoodRecognitionResult> recognizeFood(String imagePath) async {
    _idle?.cancel();
    _running++;
    try {
      final worker = await _ensureWorker();
      return await worker.recognize(imagePath).timeout(
        recognitionTimeout,
        onTimeout: () async {
          // Native code cannot be interrupted, so the whole isolate goes.
          await dispose();
          throw const RecognitionException(
            'Rozpoznávanie trvalo príliš dlho. Skús to znova alebo vyber inú fotografiu.',
          );
        },
      );
    } finally {
      _running--;
      _restartIdleTimer();
    }
  }

  void _restartIdleTimer() {
    _idle?.cancel();
    if (_running > 0 || _worker == null) return;
    _idle = Timer(idleTimeout, () => unawaited(dispose()));
  }

  @override
  Future<void> dispose() async {
    _idle?.cancel();
    final worker = _worker;
    _worker = null;
    _status = const ModelStatus(availability: ModelAvailability.notLoaded);
    try {
      (await worker)?.close();
    } catch (_) {
      // It never started, there is nothing to release.
    }
  }
}

class _Request {
  const _Request(this.id, this.imagePath);

  final int id;
  final String imagePath;
}

class _Startup {
  const _Startup(this.port, this.metadata, this.labels, this.model, this.backends);

  final SendPort port;
  final String metadata;
  final String labels;
  final TransferableTypedData model;
  final List<InferenceBackend> backends;
}

/// Handle of the background isolate.
class _Worker {
  _Worker._(this._isolate, this._requests, this._answers, this.status);

  final Isolate _isolate;
  final SendPort _requests;
  final ReceivePort _answers;
  final ModelStatus status;
  final _pending = <int, Completer<FoodRecognitionResult>>{};
  int _nextId = 0;
  bool hasEnded = false;

  static Future<_Worker> spawn(
    ModelFiles files,
    List<InferenceBackend> backends,
    Stopwatch watch,
  ) async {
    final answers = ReceivePort();
    final isolate = await Isolate.spawn(
      _main,
      _Startup(
        answers.sendPort,
        files.metadata,
        files.labels,
        TransferableTypedData.fromList([files.model]),
        backends,
      ),
      onError: answers.sendPort,
      onExit: answers.sendPort,
      debugName: 'food recognition',
    );
    final started = Completer<_Worker>();
    _Worker? worker;
    answers.listen((message) {
      switch (message) {
        case (final SendPort port, final ModelStatus status):
          worker = _Worker._(
            isolate,
            port,
            answers,
            ModelStatus(
              availability: ModelAvailability.ready,
              modelId: status.modelId,
              modelName: status.modelName,
              modelVersion: status.modelVersion,
              license: status.license,
              dishCount: status.dishCount,
              modelBytes: status.modelBytes,
              backend: status.backend,
              initializationTime: watch.elapsed,
            ),
          );
          started.complete(worker);
        case (final int id, final FoodRecognitionResult result):
          worker?._pending.remove(id)?.complete(result);
        case (final int id, final AppException error):
          worker?._pending.remove(id)?.completeError(error);
        case final AppException error:
          if (!started.isCompleted) started.completeError(error);
          answers.close();
        default:
          // The isolate ended, or an error nobody caught.
          const error = ModelException('Rozpoznávanie sa neočakávane ukončilo. Skús to znova.');
          if (!started.isCompleted) started.completeError(error);
          worker
            ?..hasEnded = true
            .._failAll(error);
          answers.close();
      }
    });
    return started.future;
  }

  Future<FoodRecognitionResult> recognize(String imagePath) {
    final id = _nextId++;
    final completer = _pending[id] = Completer();
    _requests.send(_Request(id, imagePath));
    return completer.future;
  }

  void _failAll(AppException error) {
    final waiting = _pending.values.toList();
    _pending.clear();
    for (final c in waiting) {
      c.completeError(error);
    }
  }

  void close() {
    _failAll(const RecognitionException('Rozpoznávanie bolo zrušené.'));
    // Null asks the isolate to release native memory and end by itself.
    _requests.send(null);
    _answers.close();
    // Stops it even if it is stuck, once the current native call returns.
    Timer(const Duration(seconds: 5), _isolate.kill);
  }

  static void _main(_Startup startup) {
    final LiteRTClassifier classifier;
    try {
      classifier = LiteRTClassifier.load(
        ModelFiles(
          metadata: startup.metadata,
          labels: startup.labels,
          model: startup.model.materialize().asUint8List(),
        ),
        backends: startup.backends,
      );
    } catch (e) {
      startup.port.send(_portable(e));
      return;
    }
    final m = classifier.metadata;
    final requests = ReceivePort();
    startup.port.send((
      requests.sendPort,
      ModelStatus(
        availability: ModelAvailability.ready,
        modelId: m.modelId,
        modelName: m.modelName,
        modelVersion: m.modelVersion,
        license: m.license,
        dishCount: classifier.dishes.length,
        modelBytes: m.modelBytes,
        backend: classifier.backend,
      ),
    ));
    requests.listen((message) {
      if (message is! _Request) {
        classifier.close();
        requests.close();
        return;
      }
      try {
        startup.port.send((message.id, classifier.recognize(message.imagePath)));
      } catch (e) {
        startup.port.send((message.id, _portable(e)));
      }
    });
  }

  /// Causes may hold native handles that cannot be sent between isolates.
  static AppException _portable(Object e) => switch (e) {
        ModelException() => ModelException(e.message, cause: '${e.cause}'),
        AppException() => RecognitionException(e.message, cause: '${e.cause}'),
        _ => RecognitionException('Fotografiu sa nepodarilo analyzovať.', cause: '$e'),
      };
}
