import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reflux_diary/app/navigation.dart';

import '../support/test_app.dart';

/// Every screen has to work with an empty diary and with data, in a phone and
/// a desktop window. Overflows and exceptions fail a widget test by itself.
void main() {
  const routes = {
    Routes.home: 'Dnešné jedlá',
    Routes.diary: 'Denník',
    Routes.symptoms: 'Symptómy',
    Routes.scanner: 'Skener jedla',
    Routes.foods: 'Potraviny',
    Routes.recipes: 'Recepty',
    Routes.planner: 'Jedálniček',
    Routes.analytics: 'Analytika',
    Routes.recommendations: 'Odporúčania',
    Routes.settings: 'Nastavenia',
    Routes.profile: 'Profil',
    Routes.export: 'Export a zálohy',
    Routes.mealEdit: 'Nové jedlo',
    Routes.recipeEdit: 'Nový recept',
  };

  for (final (label, size) in const [
    ('phone', Size(360, 740)),
    ('desktop', Size(1300, 900)),
  ]) {
    for (final demo in [false, true]) {
      testWidgets('all screens on $label, ${demo ? 'demo data' : 'empty diary'}', (tester) async {
        final app = await TestApp.start(tester, demo: demo, size: size);
        for (final MapEntry(:key, :value) in routes.entries) {
          await app.go(key);
          expect(tester.takeException(), isNull, reason: key);
          expect(find.text(value), findsWidgets, reason: key);
        }
        await app.stop();
      });
    }
  }

  testWidgets('phone layout survives large system text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    final problems = <String>{};
    var route = 'start';
    final original = FlutterError.onError;
    FlutterError.onError = (d) {
      final source = RegExp(r'\S+\.dart:\d+').firstMatch(d.toString())?.group(0);
      problems.add('$route: ${d.exceptionAsString().split('\n').first} $source');
    };
    final app = await TestApp.start(tester, demo: true, size: const Size(390, 844));
    for (route in routes.keys) {
      await app.go(route);
    }
    await app.stop();
    FlutterError.onError = original;
    expect(problems, isEmpty);
  });

  testWidgets('an unknown address leads home', (tester) async {
    final app = await TestApp.start(tester);
    await app.go('/neexistuje');
    expect(find.text('Dnešné jedlá'), findsOneWidget);
    await app.go(Routes.meal('chyba'));
    expect(tester.takeException(), isNull);
    await app.stop();
  });
}
