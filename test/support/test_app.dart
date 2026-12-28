import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reflux_diary/app/app.dart';
import 'package:reflux_diary/app/app_providers.dart';
import 'package:reflux_diary/app/router.dart';
import 'package:reflux_diary/core/services/file_exchange.dart';
import 'package:reflux_diary/core/services/notification_service.dart';
import 'package:reflux_diary/core/services/photo_picker.dart';
import 'package:reflux_diary/core/services/photo_storage.dart';
import 'package:reflux_diary/data/database/app_database.dart';
import 'package:reflux_diary/features/food_scanner/data/mock_food_recognition_service.dart';
import 'package:reflux_diary/features/food_scanner/domain/food_recognition.dart';
import 'package:reflux_diary/features/settings/domain/app_settings.dart';

class MemoryPhotoStorage implements PhotoStorage {
  final files = <String, Uint8List>{};

  @override
  Future<String> import(String sourcePath) async => throw UnimplementedError();
  @override
  Future<void> write(String name, Uint8List bytes) async => files[name] = bytes;
  @override
  Future<Uint8List?> read(String name) async => files[name];
  @override
  Future<List<String>> list() async => files.keys.toList();
  @override
  Future<void> delete(String name) async => files.remove(name);
  @override
  Future<void> deleteAll() async => files.clear();

  /// Always "missing", which also covers the placeholder in the UI.
  @override
  File? resolve(String? name) => null;
}

class FakeFileExchange implements FileExchange {
  final saved = <String, Uint8List>{};
  Uint8List? next;

  @override
  Future<bool> save({
    required String name,
    required Uint8List bytes,
    required String mimeType,
  }) async {
    saved[name] = bytes;
    return true;
  }

  @override
  Future<Uint8List?> pick({required List<String> extensions, int maxBytes = 0}) async => next;
}

class NoPhotos implements PhotoPicker {
  @override
  Future<bool> isCameraAvailable() async => false;
  @override
  Future<String?> pickImage() async => null;
  @override
  Future<String?> takePhoto(BuildContext context) async => null;
}

/// The real app on an in-memory database.
class TestApp {
  TestApp._(this.tester, this.container, this.files);

  final WidgetTester tester;
  final ProviderContainer container;
  final FakeFileExchange files;

  static Future<TestApp> start(
    WidgetTester tester, {
    bool onboarded = true,
    bool demo = false,
    Size size = const Size(1300, 1000),
    FoodRecognitionService? recognition,
    PhotoStorage? photos,
    PhotoPicker? picker,
  }) async {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);
    final files = FakeFileExchange();
    final container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWith((ref) {
          final db = AppDatabase.memory();
          ref.onDispose(db.close);
          return db;
        }),
        photoStorageProvider.overrideWithValue(photos ?? MemoryPhotoStorage()),
        photoPickerProvider.overrideWithValue(picker ?? NoPhotos()),
        fileExchangeProvider.overrideWithValue(files),
        // Widget tests check the screens; the real model has its own tests.
        foodRecognitionServiceProvider.overrideWithValue(recognition ?? MockFoodRecognitionService()),
        notificationServiceProvider.overrideWithValue(const NoopNotificationService()),
      ],
    );
    // Assets and seeding need real asynchronous work.
    await tester.runAsync(() async {
      await initializeDateFormatting('sk');
      Intl.defaultLocale = 'sk';
      await container.read(seedLoaderProvider).ensureLoaded();
      if (onboarded) {
        await container
            .read(dataControllerProvider)
            .completeOnboarding(nickname: 'Janka', withDemo: demo);
      }
      // Reminder and theme tests do not depend on the machine's settings.
      final settings = container.read(settingsRepositoryProvider);
      await settings.saveSettings(
        (await settings.getSettings()).copyWith(themeMode: AppThemeMode.light),
      );
      container.listen(settingsProvider, (_, _) {});
      await container.read(settingsProvider.future);
    });
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const RefluxDiaryApp()),
    );
    final app = TestApp._(tester, container, files);
    await app.settle();
    return app;
  }

  /// Lets database work and animations finish. Loading indicators never
  /// settle, so this is a fixed amount of time.
  Future<void> settle() async {
    for (var i = 0; i < 4; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 5)));
      for (var j = 0; j < 4; j++) {
        await tester.pump(const Duration(milliseconds: 80));
      }
    }
  }

  Future<void> go(String route) async {
    container.read(routerProvider).go(route);
    await settle();
  }

  Future<void> tap(Finder finder) async {
    await tester.ensureVisible(finder);
    // A page that is still scrolling ignores taps.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(finder);
    await settle();
  }

  Future<void> tapText(String text) => tap(find.text(text).last);

  /// `find.byTooltip` only knows the Tooltip of the Flutter SDK.
  Finder tooltip(String message) =>
      find.byWidgetPredicate((w) => w is Tooltip && w.message == message);

  /// Lets a message at the bottom of the window disappear.
  Future<void> waitForMessage() async {
    await tester.pump(const Duration(seconds: 7));
    await settle();
  }

  Finder field(String label) => find.descendant(
        of: find.ancestor(of: find.text(label), matching: find.byType(Column)).first,
        matching: find.byType(EditableText),
      );

  Future<void> enter(String label, String text) async {
    await tester.ensureVisible(field(label).first);
    await tester.enterText(field(label).first, text);
    await tester.pump();
  }

  /// Must run at the end of every test, before pending timers are checked.
  Future<void> stop() async {
    await tester.pumpWidget(const SizedBox());
    container.dispose();
    await tester.pump(const Duration(seconds: 10));
  }
}
