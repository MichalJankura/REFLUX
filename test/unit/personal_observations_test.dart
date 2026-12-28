import 'package:flutter_test/flutter_test.dart';
import 'package:reflux_diary/features/analytics/domain/analytics_engine.dart';
import 'package:reflux_diary/features/food_intelligence/domain/food_assessment.dart';
import 'package:reflux_diary/features/food_intelligence/domain/personal_observations.dart';
import 'package:reflux_diary/shared/models/food_enums.dart';

import '../support/builders.dart';

void main() {
  final start = DateTime(2026, 3, 1, 12);
  final garlic = ingredient('Cesnak', foodId: 'cesnak', traits: {FoodTrait.garlic});
  final rice = ingredient('Ryža', foodId: 'ryza');

  /// [bad] of [garlicMeals] garlic meals and one of the rice meals were
  /// followed by a symptom.
  AnalyticsEngine diary({required int garlicMeals, required int bad, int riceMeals = 10}) {
    final meals = [
      for (var i = 0; i < garlicMeals; i++)
        meal(start.add(Duration(days: i)), name: 'Cesnačka', ingredients: [garlic]),
      for (var i = 0; i < riceMeals; i++)
        meal(start.add(Duration(days: 40 + i)), name: 'Rizoto', ingredients: [rice]),
    ];
    return AnalyticsEngine(
      meals: meals,
      symptoms: [
        for (final m in [...meals.take(bad), if (riceMeals > 0) meals.last])
          symptom(m.consumedAt.add(const Duration(hours: 1))),
      ],
      window: const Duration(hours: 4),
    );
  }

  final now = DateTime(2026, 6);

  test('few records stay silent', () {
    expect(PersonalObservations.find(diary(garlicMeals: 4, bad: 4), [garlic], now: now), isEmpty);
    expect(PersonalObservations.find(diary(garlicMeals: 9, bad: 2), [garlic], now: now), isEmpty);
    // Nothing to compare with.
    expect(
      PersonalObservations.find(diary(garlicMeals: 9, bad: 6, riceMeals: 0), [garlic], now: now),
      isEmpty,
    );
    expect(PersonalObservations.find(diary(garlicMeals: 9, bad: 6), [], now: now), isEmpty);
  });

  test('enough records are shown with both groups', () {
    final found = PersonalObservations.find(
      diary(garlicMeals: 9, bad: 6),
      [garlic, rice],
      dishName: ' cesnačka ',
      now: now,
    );
    // Dish, food and property; rice was followed by one symptom only.
    expect({for (final a in found) a.factor.key}, {
      'dish:cesnačka',
      'food:cesnak',
      'trait:garlic',
    });
    for (final a in found) {
      expect((a.withFactorFollowed, a.withFactor), (6, 9));
      expect((a.othersFollowed, a.others), (1, 10));
    }
  });

  test('an uncertain ingredient is named as such and the result is incomplete', () {
    final sure = FoodPropertyEvaluator.evaluate([garlic]);
    final unsure = FoodPropertyEvaluator.evaluate([garlic.copyWith(isUncertain: true)]);
    String garlicText(FoodAssessment a) =>
        a.findings.firstWhere((f) => f.key == 'garlic').explanation;
    expect(garlicText(sure), 'Zdroj: Cesnak.');
    expect(garlicText(unsure), 'Zdroj: Cesnak (neisté).');
    expect(sure.level, AssessmentLevel.low);
    expect(unsure.level, AssessmentLevel.incomplete);
  });
}
