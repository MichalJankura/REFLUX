import 'package:flutter_test/flutter_test.dart';
import 'package:reflux_diary/core/extensions/date_time_x.dart';
import 'package:reflux_diary/features/analytics/domain/analytics_engine.dart';
import 'package:reflux_diary/features/analytics/domain/analytics_models.dart';
import 'package:reflux_diary/features/analytics/domain/meal_factor.dart';
import 'package:reflux_diary/features/analytics/presentation/analytics_state.dart';
import 'package:reflux_diary/shared/models/food_enums.dart';
import 'package:reflux_diary/shared/models/nutrition.dart';

import '../support/builders.dart';

void main() {
  final day = DateTime(2026, 3, 2);
  final range = DateRange(day, day.addDays(7));
  final filter = AnalyticsFilter(range: range);

  AnalyticsEngine engine(List meals, List symptoms, {int hours = 4}) => AnalyticsEngine(
        meals: meals.cast(),
        symptoms: symptoms.cast(),
        window: Duration(hours: hours),
      );

  test('an empty diary gives empty results, not errors', () {
    final e = engine([], []);
    expect(e.daily(filter), hasLength(7));
    expect(e.daily(filter).every((p) => p.average == null), isTrue);
    expect(e.hourly(filter), hasLength(24));
    expect(e.frequency(filter), isEmpty);
    expect(e.factorAssociations(filter), isEmpty);
    expect(e.stats(filter).averageIntensity, isNull);
    expect(e.stats(filter).loggedDays, 0);
  });

  test('symptoms are linked only to meals inside the window', () {
    final e = engine(
      [meal(day.add(const Duration(hours: 12)))],
      [
        symptom(day.add(const Duration(hours: 11))),
        symptom(day.add(const Duration(hours: 13))),
        symptom(day.add(const Duration(hours: 17))),
      ],
    );
    final links = e.links(filter);
    expect(links, hasLength(1));
    expect(links.single.delay, const Duration(hours: 1));
  });

  test('a symptom belongs to the most recent meal', () {
    final late = meal(day.add(const Duration(hours: 13)), name: 'Druhé');
    final e = engine(
      [meal(day.add(const Duration(hours: 12))), late],
      [symptom(day.add(const Duration(hours: 14)))],
    );
    expect(e.links(filter).single.meal.name, 'Druhé');
  });

  test('association compares meals with and without a trait', () {
    final spicy = ingredient('Chilli', traits: {FoodTrait.spicy});
    final e = engine(
      [
        for (var i = 0; i < 4; i++)
          meal(day.addDays(i).add(const Duration(hours: 12)), ingredients: [spicy]),
        for (var i = 0; i < 4; i++) meal(day.addDays(i).add(const Duration(hours: 19))),
      ],
      [for (var i = 0; i < 3; i++) symptom(day.addDays(i).add(const Duration(hours: 13)))],
    );
    final a = e.association(MealFactor.forTrait(FoodTrait.spicy), filter);
    expect((a.withFactor, a.withFactorFollowed), (4, 3));
    expect((a.others, a.othersFollowed), (4, 0));
    expect(a.difference, closeTo(0.75, 1e-9));
    expect(a.evidence, EvidenceLevel.insufficient);
  });

  test('evidence stays limited when symptoms are rare', () {
    Association make(int followed, int others) => Association(
          factor: MealFactor.highFat,
          withFactor: 30,
          withFactorFollowed: followed,
          others: 90,
          othersFollowed: others,
          meals: const [],
        );
    expect(make(2, 3).evidence, EvidenceLevel.limited);
    expect(make(6, 7).evidence, EvidenceLevel.fair);
  });

  test('symptom and meal filters combine', () {
    final e = engine(
      [
        meal(day.add(const Duration(hours: 8)), ingredients: [ingredient('Káva', foodId: 'kava')]),
        meal(day.add(const Duration(hours: 18))),
      ],
      [
        symptom(day.add(const Duration(hours: 9))),
        symptom(day.add(const Duration(hours: 9)), type: 'nausea', name: 'Nevoľnosť'),
        symptom(day.add(const Duration(hours: 19))),
      ],
    );
    final f = AnalyticsFilter(
      range: range,
      symptomTypeIds: const {'heartburn'},
      factor: MealFactor.forFood('kava', 'Káva'),
    );
    expect(e.meals(f), hasLength(1));
    expect(e.symptoms(f), hasLength(1));
  });

  test('unknown nutrients are left out of averages', () {
    final e = engine(
      [
        meal(day.add(const Duration(hours: 8)), ingredients: [
          ingredient('A', values: nutrition(fat: 30)),
        ]),
        meal(day.add(const Duration(hours: 18)), ingredients: [
          ingredient('B', values: Nutrition.unknown),
        ]),
      ],
      [symptom(day.add(const Duration(hours: 9)))],
    );
    final fat = e.nutrients(filter).firstWhere((n) => n.nutrient == Nutrient.fat);
    expect(fat.followed, 30);
    expect(fat.others, isNull);
    expect(fat.othersCount, 0);
  });

  test('range end is exclusive and previous period has the same length', () {
    final e = engine([], [symptom(day.addDays(7)), symptom(day)]);
    expect(e.stats(filter).symptomCount, 1);
    final previous = AnalyticsEngine.previous(range);
    expect(previous.to, range.from);
    expect(previous.from.daysUntil(previous.to), 7);
  });

  test('onset buckets hold every link once', () {
    final e = engine(
      [meal(day.add(const Duration(hours: 12)))],
      [for (final m in [5, 40, 100, 239]) symptom(day.add(Duration(hours: 12, minutes: m)))],
    );
    expect(e.onset(filter).fold(0, (s, b) => s + b.links.length), e.links(filter).length);
  });

  test('daylight saving change does not lose or duplicate a day', () {
    final march = DateRange(DateTime(2026, 3), DateTime(2026, 4));
    final days = engine([], []).daily(AnalyticsFilter(range: march));
    expect(days, hasLength(31));
    expect({for (final d in days) d.day!.dayKey}, hasLength(31));
  });

  group('period selection', () {
    test('week starts on Monday, month covers the calendar month', () {
      final wednesday = DateTime(2026, 2, 11);
      final week = AnalyticsViewNotifier.rangeFor(AnalyticsPeriod.week, wednesday);
      expect(week.from, DateTime(2026, 2, 9));
      final month = AnalyticsViewNotifier.rangeFor(AnalyticsPeriod.month, wednesday);
      expect((month.from, month.to), (DateTime(2026, 2), DateTime(2026, 3)));
    });

    test('a month is compared with the whole previous month', () {
      final view = AnalyticsView(
        period: AnalyticsPeriod.month,
        range: DateRange(DateTime(2026, 3), DateTime(2026, 4)),
      );
      expect(view.compareRange.from, DateTime(2026, 2));
      expect(view.compareRange.to, DateTime(2026, 3));
    });
  });
}
