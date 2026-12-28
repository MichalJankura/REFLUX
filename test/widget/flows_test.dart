import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reflux_diary/app/app_providers.dart';
import 'package:reflux_diary/app/navigation.dart';
import 'package:reflux_diary/core/extensions/date_time_x.dart';
import 'package:reflux_diary/core/widgets/widgets.dart';
import 'package:reflux_diary/features/analytics/presentation/analytics_state.dart';

import '../support/builders.dart';
import '../support/test_app.dart';

void main() {
  testWidgets('first launch with an empty diary', (tester) async {
    final app = await TestApp.start(tester, onboarded: false);
    expect(find.text('Vitaj v Reflux Diary'), findsOneWidget);
    await app.enter('Ako ťa máme oslovovať?', 'Eva');
    await app.tapText('Začať');
    expect(find.textContaining('Eva'), findsWidgets);
    expect(await app.container.read(mealRepositoryProvider).getMeals(), isEmpty);
    await app.stop();
  });

  testWidgets('first launch with demo data, which can be removed', (tester) async {
    final app = await TestApp.start(tester, onboarded: false);
    await app.tapText('S ukážkovými záznamami');
    await app.tapText('Začať');
    final repo = app.container.read(mealRepositoryProvider);
    final meals = await repo.getMeals();
    expect(meals.length, greaterThan(100));
    expect(meals.every((m) => m.isDemo), isTrue);
    await app.go(Routes.settings);
    await app.tapText('Vymazať ukážkové záznamy');
    await app.tap(find.text('Vymazať'));
    expect(await repo.getMeals(), isEmpty);
    expect(find.text('Pridať ukážkové záznamy'), findsOneWidget);
    await app.stop();
  });

  testWidgets('add, edit, delete and restore a meal', (tester) async {
    final app = await TestApp.start(tester);
    final repo = app.container.read(mealRepositoryProvider);
    await app.go(Routes.mealEdit);

    await app.tapText('Zapísať do denníka');
    expect(find.text('Zadaj názov alebo pridaj aspoň jednu potravinu.'), findsOneWidget);
    expect(await repo.getMeals(), isEmpty);

    await app.enter('Názov jedla', 'Ryžová kaša');
    await app.tapText('Zapísať do denníka');
    expect((await repo.getMeals()).single.name, 'Ryžová kaša');
    expect(find.text('Ryžová kaša'), findsWidgets);

    await app.go(Routes.diary);
    await app.tapText('Ryžová kaša');
    await app.tap(app.tooltip('Upraviť'));
    await app.enter('Názov jedla', 'Ovsená kaša');
    await app.tapText('Uložiť zmeny');
    expect((await repo.getMeals()).single.name, 'Ovsená kaša');

    await app.go(Routes.diary);
    await app.tapText('Ovsená kaša');
    await app.tap(app.tooltip('Odstrániť'));
    expect(await repo.getMeals(), isEmpty);
    await app.tapText('Vrátiť');
    expect((await repo.getMeals()).single.name, 'Ovsená kaša');
    await app.stop();
  });

  testWidgets('food from the database fills in nutrition', (tester) async {
    final app = await TestApp.start(tester);
    await app.go(Routes.mealEdit);
    await app.tapText('Pridať potravinu');
    await tester.enterText(find.byType(EditableText).last, 'banan');
    await app.settle();
    await app.tapText('Banán');
    await app.tapText('Potvrdiť');
    await app.tapText('Zapísať do denníka');
    final m = (await app.container.read(mealRepositoryProvider).getMeals()).single;
    expect(m.name, 'Banán');
    expect(m.nutritionalValues.isComplete, isTrue);
    await app.stop();
  });

  testWidgets('leaving an unsaved meal asks first', (tester) async {
    final app = await TestApp.start(tester);
    await app.go(Routes.mealEdit);
    await app.enter('Názov jedla', 'Rozpísané');
    await app.tap(app.tooltip('Späť'));
    expect(find.byType(AppDialog), findsOneWidget);
    expect(find.text('Nové jedlo'), findsOneWidget);
    await app.stop();
  });

  testWidgets('record a symptom', (tester) async {
    final app = await TestApp.start(tester);
    await app.tapText('Zaznamenať symptóm');
    await app.tapText('Nevoľnosť');
    await app.tapText('Uložiť');
    final s = (await app.container.read(symptomRepositoryProvider).getEntries()).single;
    expect(s.typeName, 'Nevoľnosť');
    await app.go(Routes.symptoms);
    expect(find.text('Nevoľnosť'), findsWidgets);
    await app.stop();
  });

  testWidgets('keyboard shortcuts open sections and a new meal', (tester) async {
    final app = await TestApp.start(tester);
    Future<void> ctrl(LogicalKeyboardKey key) async {
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(key);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await app.settle();
    }

    await ctrl(LogicalKeyboardKey.digit7);
    expect(find.text('Plán'), findsOneWidget);
    await ctrl(LogicalKeyboardKey.keyN);
    expect(find.text('Nové jedlo'), findsOneWidget);
    await app.stop();
  });

  testWidgets('planned meal becomes a diary entry', (tester) async {
    final app = await TestApp.start(tester, size: const Size(390, 844));
    final today = DateTime.now().startOfDay;
    await app.container
        .read(plannerRepositoryProvider)
        .savePlannedMeal(planned(today, name: 'Losos na pare'));
    await app.go(Routes.planner);
    expect(find.text('Losos na pare'), findsOneWidget);
    await app.tap(find.byIcon(Icons.radio_button_unchecked_rounded).first);
    final meals = await app.container.read(mealRepositoryProvider).getMeals();
    expect(meals.single.name, 'Losos na pare');
    await app.stop();
  });

  testWidgets('analytics: periods, comparison, filter and chart as table', (tester) async {
    final app = await TestApp.start(tester, demo: true, size: const Size(1300, 5000));
    await app.go(Routes.analytics);
    AnalyticsView view() => app.container.read(analyticsViewProvider);
    for (final label in ['Deň', 'Týždeň', '3 mes.', 'Mesiac']) {
      await app.tapText(label);
      expect(tester.takeException(), isNull, reason: label);
    }
    final month = view().range.from;
    await app.tap(app.tooltip('Skoršie obdobie'));
    expect(view().range.from.isBefore(month), isTrue);

    await app.tapText('Porovnať obdobia');
    await app.tap(find.byType(AppSwitch));
    await app.tapText('Hotovo');
    expect(view().isComparing, isTrue);
    expect(find.textContaining('predtým'), findsWidgets);

    await app.tapText('Všetky symptómy');
    await app.tapText('Pálenie záhy');
    await app.tapText('Hotovo');
    expect(view().symptomTypeIds, hasLength(1));

    await app.tapText('Všetky jedlá');
    await app.tapText('Viac tuku');
    expect(view().factor?.key, 'fat');
    await app.tapText('Zrušiť filtre');
    expect(view().factor, isNull);

    await app.tap(app.tooltip('Zobraziť ako tabuľku').first);
    expect(app.tooltip('Zobraziť graf'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await app.stop();
  });

  testWidgets('exports are created and a wrong backup is refused', (tester) async {
    final app = await TestApp.start(tester, demo: true);
    await app.go(Routes.export);
    await app.tapText('Jedlá');
    expect(app.files.saved.keys.single, endsWith('.csv'));
    await app.tapText('Vytvoriť zálohu');
    expect(app.files.saved.keys.last, endsWith('.zip'));
    await app.waitForMessage();

    app.files.next = Uint8List.fromList([1, 2, 3]);
    await app.tapText('Obnoviť zo zálohy');
    expect(find.text('Súbor nie je zálohou aplikácie Reflux Diary.'), findsOneWidget);
    await app.waitForMessage();

    app.files.next = app.files.saved.values.last;
    await app.tapText('Obnoviť zo zálohy');
    expect(find.text('Pridať chýbajúce záznamy'), findsOneWidget);
    final before = (await app.container.read(mealRepositoryProvider).getMeals()).length;
    await app.tapText('Pridať chýbajúce záznamy');
    expect((await app.container.read(mealRepositoryProvider).getMeals()).length, before);
    await app.stop();
  });

  testWidgets('deleting everything returns to the first launch', (tester) async {
    final app = await TestApp.start(tester, demo: true);
    await app.go(Routes.settings);
    await app.tapText('Vymazať všetky údaje');
    await app.tapText('Vymazať všetko');
    await app.settle();
    expect(find.text('Vitaj v Reflux Diary'), findsOneWidget);
    expect(await app.container.read(mealRepositoryProvider).getMeals(), isEmpty);
    expect(await app.container.read(profileRepositoryProvider).getProfile(), isNull);
    expect(await app.container.read(foodRepositoryProvider).getAllFoods(), hasLength(201));
    await app.stop();
  });

  testWidgets('dark theme is saved', (tester) async {
    final app = await TestApp.start(tester);
    await app.go(Routes.settings);
    await app.tapText('Tmavý');
    final context = tester.element(find.text('Tmavý'));
    expect(Theme.of(context).brightness, Brightness.dark);
    await app.stop();
  });
}
