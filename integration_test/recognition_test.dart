import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:integration_test/integration_test.dart';
import 'package:path/path.dart' as p;
import 'package:reflux_diary/features/food_scanner/data/image_preprocessor.dart';
import 'package:reflux_diary/features/food_scanner/data/litert_food_recognition_service.dart';
import 'package:reflux_diary/features/food_scanner/domain/food_recognition.dart';

/// The shipped model on the real device, once per backend, with timings.
///
///     flutter drive --profile -d windows --driver test_driver/integration_test.dart --target integration_test/recognition_test.dart
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;
  setUpAll(() async => dir = await Directory.systemTemp.createTemp('reflux_recognition'));
  tearDownAll(() => dir.delete(recursive: true));

  double ms(Duration d) => d.inMicroseconds / 1000;
  String stats(Iterable<double> values) {
    final sorted = values.toList()..sort();
    return 'medián ${sorted[sorted.length ~/ 2].toStringAsFixed(1)} ms, '
        'najviac ${sorted.last.toStringAsFixed(1)} ms';
  }

  double rss() => ProcessInfo.currentRss / (1024 * 1024);

  for (final backends in [
    InferenceBackend.values,
    const [InferenceBackend.cpu],
  ]) {
    testWidgets('recognition with ${backends.first.name}', (tester) async {
      await tester.runAsync(() async {
        // The picture of the self test: its answer is known from Python.
        final pattern = File(p.join(dir.path, 'pattern.png'));
        await pattern.writeAsBytes(img.encodePng(img.Image.fromBytes(
          width: 192,
          height: 192,
          bytes: ImagePreprocessor.selfTestPattern(192, 192).buffer,
          numChannels: 3,
        )));
        // As large as the photos the app stores.
        final random = Random(1);
        final large = img.Image(width: 1600, height: 1200);
        for (final px in large) {
          px.setRgb(px.x * 255 ~/ 1600, px.y * 255 ~/ 1200, random.nextInt(256));
        }
        final photo = File(p.join(dir.path, 'photo.jpg'));
        await photo.writeAsBytes(img.encodeJpg(large, quality: 85));

        final before = rss();
        final service = LiteRTFoodRecognitionService(backends: backends);
        await service.initialize();
        final status = await service.getModelStatus();
        expect(status.availability, ModelAvailability.ready);
        expect(status.backend, backends.first);
        final loaded = rss();

        final known = await service.recognizeFood(pattern.path);
        expect(known.isSimulated, isFalse);
        expect(known.predictions.first.confidence, closeTo(0.234, 0.05));

        final watch = Stopwatch();
        final runs = <(FoodRecognitionResult, double)>[];
        for (var i = 0; i < 15; i++) {
          watch
            ..reset()
            ..start();
          final r = await service.recognizeFood(photo.path);
          runs.add((r, ms(watch.elapsed)));
        }
        final used = rss();
        await service.dispose();
        await Future<void>.delayed(const Duration(seconds: 1));
        expect((await service.getModelStatus()).availability, ModelAvailability.notLoaded);

        debugPrint('MERANIE ${Platform.operatingSystem} '
            '${kProfileMode ? 'profile' : kReleaseMode ? 'release' : 'debug'} '
            '${status.backend!.name}, ${Platform.numberOfProcessors} jadier');
        debugPrint('  načítanie: ${ms(status.initializationTime!).toStringAsFixed(0)} ms');
        debugPrint('  dekódovanie 1600x1200: ${stats(runs.map((r) => ms(r.$1.timings.decoding)))}');
        debugPrint('  zmenšenie: ${stats(runs.map((r) => ms(r.$1.timings.preprocessing)))}');
        debugPrint('  výpočet modelu: ${stats(runs.map((r) => ms(r.$1.timings.inference)))}');
        debugPrint('  spolu pre aplikáciu: ${stats(runs.map((r) => r.$2))}');
        debugPrint('  pamäť procesu: ${before.toStringAsFixed(0)} -> po načítaní '
            '${loaded.toStringAsFixed(0)} -> pri práci ${used.toStringAsFixed(0)} -> po uvoľnení '
            '${rss().toStringAsFixed(0)} MB');
      });
    });
  }

  testWidgets('the interface keeps drawing during a recognition', (tester) async {
    await tester.runAsync(() async {
      final photo = File(p.join(dir.path, 'photo.jpg'));
      final service = LiteRTFoodRecognitionService();
      await service.initialize();
      // Longest time the UI isolate was not able to run anything else.
      var longest = Duration.zero;
      var running = true;
      final watch = Stopwatch()..start();
      final ticks = () async {
        while (running) {
          final start = watch.elapsed;
          await Future<void>.delayed(const Duration(milliseconds: 4));
          final gap = watch.elapsed - start;
          if (gap > longest) longest = gap;
        }
      }();
      for (var i = 0; i < 5; i++) {
        await service.recognizeFood(photo.path);
      }
      running = false;
      await ticks;
      await service.dispose();
      debugPrint('MERANIE najdlhšia pauza hlavného vlákna: ${ms(longest).toStringAsFixed(1)} ms');
      expect(longest, lessThan(const Duration(milliseconds: 150)));
    });
  });
}
