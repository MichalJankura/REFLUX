import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reflux_diary/app/app.dart';
import 'package:reflux_diary/app/app_providers.dart';
import 'package:reflux_diary/app/bootstrap.dart';
import 'package:reflux_diary/app/navigation.dart';
import 'package:reflux_diary/app/router.dart';
import 'package:reflux_diary/core/services/notification_service.dart';
import 'package:reflux_diary/features/settings/domain/app_settings.dart';

/// Opens every screen with demo data in both themes and window sizes. Layout
/// overflows and exceptions fail the test. Images go to build/screens.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  const only = String.fromEnvironment('ONLY');
  final boundary = GlobalKey();

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 60));
    }
  }

  Future<void> capture(WidgetTester tester, String name) async {
    final object = boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await object.toImage();
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File('build/screens/$name.png');
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes!.buffer.asUint8List());
  }

  for (final (label, size, theme) in const [
    ('desktop_light', Size(1360, 900), AppThemeMode.light),
    ('desktop_dark', Size(1360, 900), AppThemeMode.dark),
    ('mobile_light', Size(390, 844), AppThemeMode.light),
    ('mobile_dark', Size(390, 844), AppThemeMode.dark),
  ]) {
    if (only.isNotEmpty && only != label) continue;
    testWidgets('screens $label', (tester) async {
      // Collected so that one run reports the problems of all screens.
      final problems = <String>{};
      var page = 'onboarding';
      final handler = FlutterError.onError;
      FlutterError.onError = (details) {
        final at = RegExp(r'reflux_diary/\S+').firstMatch(
          details.toDiagnosticsNode().toStringDeep(),
        );
        problems.add('$page: ${details.exceptionAsString().split('\n').first} '
            '${at?.group(0) ?? details.stack.toString().split('\n').take(4).join(' | ')}');
      };
      // Long pages are captured in full by a tall window.
      const tall = 3200.0;
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
      final root = await Directory.systemTemp.createTemp('reflux_screens');
      final container = await createAppContainer(
        root,
        overrides: [
          notificationServiceProvider.overrideWithValue(const NoopNotificationService()),
        ],
      );
      addTearDown(() async {
        container.dispose();
        await Future<void>.delayed(const Duration(milliseconds: 300));
        try {
          await root.delete(recursive: true);
        } on FileSystemException {
          // Windows may still hold the database file; it is in temp anyway.
        }
      });
      final settings = container.read(settingsRepositoryProvider);
      await settings.saveSettings((await settings.getSettings()).copyWith(themeMode: theme));
      await tester.pumpWidget(
        RepaintBoundary(
          key: boundary,
          child: UncontrolledProviderScope(container: container, child: const RefluxDiaryApp()),
        ),
      );
      await settle(tester);
      await capture(tester, '${label}_00_onboarding');

      await container
          .read(dataControllerProvider)
          .completeOnboarding(nickname: 'Janka', withDemo: true);
      await settle(tester);
      final GoRouter router = container.read(routerProvider);
      final meal = (await container.read(mealRepositoryProvider).getMeals()).first;
      final recipe = (await container.read(recipeRepositoryProvider).getRecipes()).first;
      final pages = {
        'home': Routes.home,
        'diary': Routes.diary,
        'symptoms': Routes.symptoms,
        'scanner': Routes.scanner,
        'foods': Routes.foods,
        'recipes': Routes.recipes,
        'planner': Routes.planner,
        'analytics': Routes.analytics,
        'recommendations': Routes.recommendations,
        'settings': Routes.settings,
        'more': Routes.more,
        'profile': Routes.profile,
        'export': Routes.export,
        'meal_new': Routes.mealEdit,
        'meal': Routes.meal(meal.id),
        'recipe_new': Routes.recipeEdit,
        'recipe': Routes.recipe(recipe.id),
      };
      for (final (i, MapEntry(:key, :value)) in pages.entries.indexed) {
        const long = {'home', 'analytics', 'meal', 'recipe', 'recommendations', 'settings'};
        tester.view.physicalSize = long.contains(key) ? Size(size.width, tall) : size;
        page = key;
        router.go(value);
        await settle(tester);
        await capture(tester, '${label}_${(i + 1).toString().padLeft(2, '0')}_$key');
      }
      FlutterError.onError = handler;
      expect(problems, isEmpty, reason: problems.join('\n'));
    });
  }
}
