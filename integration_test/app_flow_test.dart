import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:reflux_diary/app/app.dart';
import 'package:reflux_diary/app/app_providers.dart';
import 'package:reflux_diary/app/bootstrap.dart';
import 'package:reflux_diary/app/navigation.dart';
import 'package:reflux_diary/app/router.dart';
import 'package:reflux_diary/core/services/notification_service.dart';
import 'package:reflux_diary/features/recipes/domain/recipe.dart';

import '../test/support/test_app.dart' show FakeFileExchange;

/// The real app with a real database file: first launch, a meal, a symptom,
/// a restart and the exports. Works in its own temporary folder.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('records survive a restart and can be exported', (tester) async {
    final root = await Directory.systemTemp.createTemp('reflux_flow');
    final files = FakeFileExchange();

    Future<void> settle([int frames = 14]) async {
      for (var i = 0; i < frames; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
    }

    Future<ProviderContainer> launch() async {
      final container = await createAppContainer(root, overrides: [
        notificationServiceProvider.overrideWithValue(const NoopNotificationService()),
        fileExchangeProvider.overrideWithValue(files),
      ]);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          key: UniqueKey(),
          container: container,
          child: const RefluxDiaryApp(),
        ),
      );
      await settle();
      return container;
    }

    Future<void> tap(String text) async {
      final finder = find.text(text).last;
      await tester.ensureVisible(finder);
      await settle(8);
      await tester.tap(finder);
      await settle();
    }

    var container = await launch();
    await tap('Začať');
    container.read(routerProvider).go(Routes.mealEdit);
    await settle();
    await tap('Pridať potravinu');
    await tester.enterText(find.byType(EditableText).last, 'banan');
    await settle();
    await tap('Banán');
    await tap('Potvrdiť');
    await tap('Zapísať do denníka');

    container.read(routerProvider).go(Routes.home);
    await settle();
    await tap('Symptóm');
    await tap('Pálenie záhy');
    await tap('Uložiť');

    // Restart: everything is read from the file again.
    await tester.pumpWidget(const SizedBox());
    container.dispose();
    await settle();
    container = await launch();
    expect(find.text('Vitaj v Reflux Diary'), findsNothing);
    expect(find.text('Banán'), findsWidgets);
    expect((await container.read(mealRepositoryProvider).getMeals()).single.name, 'Banán');
    expect(await container.read(symptomRepositoryProvider).getEntries(), hasLength(1));

    final recipes = await container.read(recipeRepositoryProvider).getRecipes();
    await container
        .read(recipeRepositoryProvider)
        .saveUserData(recipes.first.id, const RecipeUserData(isFavorite: true));

    // Demo records make the report long enough to be worth looking at.
    await container.read(dataControllerProvider).loadDemoData();
    container.read(routerProvider).go(Routes.export);
    await settle();
    await tap('Vytvoriť PDF');
    await settle(60);
    await tap('Vytvoriť zálohu');
    await settle(60);
    expect(files.saved.keys, [endsWith('.pdf'), endsWith('.zip')]);
    // Kept for a look at the results; a phone has no project folder.
    for (final MapEntry(:key, :value) in Platform.isWindows ? files.saved.entries : const <MapEntry<String, Uint8List>>[]) {
      final out = File(p.join('build', 'exports', 'sample${p.extension(key)}'));
      await out.parent.create(recursive: true);
      await out.writeAsBytes(value);
    }

    await tester.pumpWidget(const SizedBox());
    container.dispose();
    await settle(20);
    try {
      await root.delete(recursive: true);
    } on FileSystemException {
      // Windows may still hold the database file; it is in temp anyway.
    }
  });
}
