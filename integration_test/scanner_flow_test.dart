import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reflux_diary/app/app.dart';
import 'package:reflux_diary/app/app_providers.dart';
import 'package:reflux_diary/app/bootstrap.dart';
import 'package:reflux_diary/app/navigation.dart';
import 'package:reflux_diary/app/router.dart';
import 'package:reflux_diary/core/services/notification_service.dart';
import 'package:reflux_diary/core/services/photo_picker.dart';
import 'package:reflux_diary/features/food_diary/domain/meal.dart';

/// Any photo can be used: --dart-define=PHOTO=C:/photo.jpg. The answer of the
/// model is not checked here, only that its result reaches the diary.
const _photo = String.fromEnvironment(
  'PHOTO',
  defaultValue: 'test/fixtures/recognition/plate.png',
);

class _Picker implements PhotoPicker {
  @override
  Future<bool> isCameraAvailable() async => false;
  @override
  Future<String?> pickImage() async => File(_photo).absolute.path;
  @override
  Future<String?> takePhoto(BuildContext context) async => null;
}

/// The scanner on a desktop window with the real model, database and photo
/// storage. Images go to build/screens.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a photo becomes a diary entry', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1360, 900);
    addTearDown(tester.view.reset);
    final boundary = GlobalKey();
    final root = await Directory.systemTemp.createTemp('reflux_scan');
    final container = await createAppContainer(root, overrides: [
      notificationServiceProvider.overrideWithValue(const NoopNotificationService()),
      photoPickerProvider.overrideWithValue(_Picker()),
    ]);
    addTearDown(container.dispose);

    Future<void> settle() async {
      for (var i = 0; i < 14; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
    }

    Future<void> waitFor(String text) async {
      for (var i = 0; i < 100 && find.text(text).evaluate().isEmpty; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.text(text), findsWidgets);
      await settle();
    }

    Future<void> capture(String name) async {
      final object = boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await object.toImage();
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      final file = File('build/screens/scan_$name.png');
      await file.parent.create(recursive: true);
      await file.writeAsBytes(bytes!.buffer.asUint8List());
    }

    Future<void> tap(String text) async {
      await tester.tap(find.text(text).last);
      await settle();
    }

    await tester.pumpWidget(RepaintBoundary(
      key: boundary,
      child: UncontrolledProviderScope(container: container, child: const RefluxDiaryApp()),
    ));
    await settle();
    await container.read(dataControllerProvider).completeOnboarding(nickname: '', withDemo: false);
    await settle();
    container.read(routerProvider).go(Routes.scanner);
    await waitFor('Vybrať fotografiu');
    await capture('1_home');
    await tap('Vybrať fotografiu');
    await waitFor('Rozpoznať jedlo');
    await capture('2_photo');
    await tap('Rozpoznať jedlo');
    await waitFor('Čo je na fotografii?');
    await capture('3_dish');
    await tester.enterText(find.byType(EditableText).last, 'Skúšobné jedlo');
    await settle();
    await tap('Potvrdiť jedlo');
    await waitFor('Zloženie');
    await capture('4_ingredients');
    await tap('Pokračovať');
    await capture('5_profile');
    await tap('Pokračovať');
    await capture('6_save');
    await tap('Uložiť do denníka');

    final meal = (await container.read(mealRepositoryProvider).getMeals()).single;
    expect(meal.name, 'Skúšobné jedlo');
    expect(meal.source, MealSource.scanner);
    expect(meal.recognition, isNotNull);
    expect(File('${root.path}/photos/${meal.photoPath}').existsSync(), isTrue);
  });
}
