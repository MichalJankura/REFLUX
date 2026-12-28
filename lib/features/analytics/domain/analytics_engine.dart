import '../../../core/extensions/date_time_x.dart';
import '../../../shared/models/nutrition.dart';
import '../../food_diary/domain/meal.dart';
import '../../symptoms/domain/symptom.dart';
import 'analytics_models.dart';
import 'meal_factor.dart';

/// Pure calculations over the diary.
///
/// "Followed" means a symptom started within [window] after the meal. That is
/// a temporal co-occurrence only; nothing here implies causation.
class AnalyticsEngine {
  AnalyticsEngine({
    required List<Meal> meals,
    required List<SymptomEntry> symptoms,
    this.window = const Duration(hours: 4),
  })  : _meals = [...meals]..sort((a, b) => a.consumedAt.compareTo(b.consumedAt)),
        // Intensity 0 records a day without trouble, not a symptom.
        _symptoms = symptoms.where((s) => s.intensity > 0).toList()
          ..sort((a, b) => a.startedAt.compareTo(b.startedAt)),
        _calmRecords = symptoms.where((s) => s.intensity == 0).toList();

  final List<Meal> _meals;
  final List<SymptomEntry> _symptoms;
  final List<SymptomEntry> _calmRecords;
  final Duration window;

  bool _typeMatches(SymptomEntry s, AnalyticsFilter f) =>
      f.symptomTypeIds.isEmpty || f.symptomTypeIds.contains(s.typeId);

  bool _follows(SymptomEntry s, Meal m) {
    final delay = s.startedAt.difference(m.consumedAt);
    return !delay.isNegative && delay <= window;
  }

  /// Symptoms of the selected types that started within [window] after [meal].
  /// Looks past the end of the range so late-evening meals are not cut off.
  List<SymptomEntry> _after(Meal meal, AnalyticsFilter f) {
    final result = <SymptomEntry>[];
    for (var i = _firstSymptomFrom(meal.consumedAt); i < _symptoms.length; i++) {
      final s = _symptoms[i];
      if (!_follows(s, meal)) break;
      if (_typeMatches(s, f)) result.add(s);
    }
    return result;
  }

  int _firstSymptomFrom(DateTime time) {
    var lo = 0;
    var hi = _symptoms.length;
    while (lo < hi) {
      final mid = (lo + hi) >> 1;
      _symptoms[mid].startedAt.isBefore(time) ? lo = mid + 1 : hi = mid;
    }
    return lo;
  }

  List<Meal> meals(AnalyticsFilter f) => [
        for (final m in _meals)
          if (f.range.contains(m.consumedAt) && (f.factor?.matches(m) ?? true)) m,
      ];

  List<SymptomEntry> symptoms(AnalyticsFilter f) {
    final inRange = [
      for (final s in _symptoms)
        if (f.range.contains(s.startedAt) && _typeMatches(s, f)) s,
    ];
    final factor = f.factor;
    if (factor == null) return inRange;
    final candidates = _meals.where(factor.matches).toList();
    return [
      for (final s in inRange)
        if (candidates.any((m) => _follows(s, m))) s,
    ];
  }

  List<IntensityPoint> hourly(AnalyticsFilter f) {
    final buckets = List.generate(24, (_) => <SymptomEntry>[]);
    for (final s in symptoms(f)) {
      buckets[s.startedAt.hour].add(s);
    }
    return [
      for (final (hour, entries) in buckets.indexed)
        IntensityPoint(hour: hour, entries: entries),
    ];
  }

  List<IntensityPoint> daily(AnalyticsFilter f) {
    final byDay = <String, List<SymptomEntry>>{};
    for (final s in symptoms(f)) {
      byDay.putIfAbsent(s.startedAt.dayKey, () => []).add(s);
    }
    return [
      for (var d = f.range.from; d.isBefore(f.range.to); d = d.addDays(1))
        IntensityPoint(day: d, entries: byDay[d.dayKey] ?? const []),
    ];
  }

  List<SymptomFrequency> frequency(AnalyticsFilter f) {
    final byType = <String, List<SymptomEntry>>{};
    for (final s in symptoms(f)) {
      byType.putIfAbsent(s.typeId, () => []).add(s);
    }
    return [
      for (final MapEntry(:key, :value) in byType.entries)
        SymptomFrequency(typeId: key, name: value.last.typeName, entries: value),
    ]..sort((a, b) => b.count.compareTo(a.count));
  }

  Association association(MealFactor factor, AnalyticsFilter f) {
    var withFactor = 0;
    var others = 0;
    var othersFollowed = 0;
    final followedMeals = <Meal>[];
    for (final meal in _meals.where((m) => f.range.contains(m.consumedAt))) {
      final followed = _after(meal, f).isNotEmpty;
      if (factor.matches(meal)) {
        withFactor++;
        if (followed) followedMeals.add(meal);
      } else {
        others++;
        if (followed) othersFollowed++;
      }
    }
    return Association(
      factor: factor,
      withFactor: withFactor,
      withFactorFollowed: followedMeals.length,
      others: others,
      othersFollowed: othersFollowed,
      meals: followedMeals,
    );
  }

  /// Properties, strongest difference first; those never eaten are left out.
  List<Association> factorAssociations(AnalyticsFilter f) =>
      _rank([for (final factor in MealFactor.all) association(factor, f)]);

  /// Individual foods eaten at least [minimum] times.
  List<Association> foodAssociations(AnalyticsFilter f, {int minimum = 3}) {
    final names = <String, String>{};
    final counts = <String, int>{};
    for (final meal in _meals.where((m) => f.range.contains(m.consumedAt))) {
      for (final id in {for (final i in meal.ingredients) ?i.foodId}) {
        counts[id] = (counts[id] ?? 0) + 1;
      }
      for (final i in meal.ingredients) {
        if (i.foodId case final id?) names[id] = i.name;
      }
    }
    return _rank([
      for (final MapEntry(key: id, value: count) in counts.entries)
        if (count >= minimum) association(MealFactor.forFood(id, names[id]!), f),
    ]);
  }

  List<Association> _rank(List<Association> items) => items
    .where((a) => a.withFactor > 0)
    .toList()
    ..sort((a, b) {
      // Observations with too little data never outrank better supported ones.
      final aWeak = a.evidence == EvidenceLevel.insufficient ? 1 : 0;
      final bWeak = b.evidence == EvidenceLevel.insufficient ? 1 : 0;
      return aWeak != bWeak ? aWeak - bWeak : b.difference.compareTo(a.difference);
    });

  /// Each symptom is paired with the last meal before it, within the window.
  List<MealSymptomLink> links(AnalyticsFilter f) {
    final result = <MealSymptomLink>[];
    for (final s in symptoms(f)) {
      Meal? last;
      for (final m in _meals) {
        if (m.consumedAt.isAfter(s.startedAt)) break;
        last = m;
      }
      if (last != null && _follows(s, last)) {
        result.add(MealSymptomLink(meal: last, symptom: s));
      }
    }
    return result;
  }

  List<OnsetBucket> onset(AnalyticsFilter f, {int bucketMinutes = 30}) {
    final all = links(f);
    return [
      for (var from = 0; from < window.inMinutes; from += bucketMinutes)
        OnsetBucket(
          fromMinutes: from,
          toMinutes: from + bucketMinutes,
          links: [
            for (final l in all)
              if (l.delay.inMinutes >= from &&
                  (l.delay.inMinutes < from + bucketMinutes ||
                      // The very end of the window belongs to the last bucket.
                      (from + bucketMinutes >= window.inMinutes)))
                l,
          ],
        ),
    ];
  }

  List<NutrientComparison> nutrients(AnalyticsFilter f) {
    final followed = <Meal>[];
    final others = <Meal>[];
    for (final m in meals(f)) {
      (_after(m, f).isEmpty ? others : followed).add(m);
    }
    (double?, int) average(List<Meal> group, Nutrient n) {
      // Partially known totals would bias the average downwards.
      final values = [
        for (final m in group)
          if (m.nutritionalValues case final s when !s.isPartial(n)) ?s[n],
      ];
      return values.isEmpty
          ? (null, 0)
          : (values.reduce((a, b) => a + b) / values.length, values.length);
    }

    return [
      for (final n in Nutrient.values)
        if (n != Nutrient.caffeine)
          () {
            final (a, aCount) = average(followed, n);
            final (b, bCount) = average(others, n);
            return NutrientComparison(
              nutrient: n,
              followed: a,
              followedCount: aCount,
              others: b,
              othersCount: bCount,
            );
          }(),
    ];
  }

  PeriodStats stats(AnalyticsFilter f) {
    final entries = symptoms(f);
    final symptomDays = {for (final s in entries) s.startedAt.dayKey};
    final logged = {
      ...symptomDays,
      for (final m in _meals)
        if (f.range.contains(m.consumedAt)) m.consumedAt.dayKey,
      for (final s in _calmRecords)
        if (f.range.contains(s.startedAt)) s.startedAt.dayKey,
    };
    return PeriodStats(
      range: f.range,
      mealCount: meals(f).length,
      symptomCount: entries.length,
      averageIntensity: entries.isEmpty
          ? null
          : entries.fold(0, (sum, e) => sum + e.intensity) / entries.length,
      loggedDays: logged.length,
      symptomDays: symptomDays.length,
    );
  }

  /// The last [count] calendar months up to the end of the filtered range.
  List<PeriodStats> monthly(AnalyticsFilter f, {int count = 6}) {
    final last = f.range.to.addDays(-1).startOfMonth;
    return [
      for (var i = count - 1; i >= 0; i--)
        stats(f.withRange(DateRange(
          DateTime(last.year, last.month - i),
          DateTime(last.year, last.month - i + 1),
        ))),
    ];
  }

  List<TolerancePoint> tolerance(MealFactor factor, AnalyticsFilter f) => [
        for (var week = f.range.from.startOfWeek;
            week.isBefore(f.range.to);
            week = week.addDays(7))
          () {
            final range = DateRange(week, week.addDays(7));
            final weekMeals = [
              for (final m in _meals)
                if (range.contains(m.consumedAt) &&
                    f.range.contains(m.consumedAt) &&
                    factor.matches(m))
                  m,
            ];
            return TolerancePoint(
              weekStart: week,
              meals: weekMeals,
              followed: weekMeals.where((m) => _after(m, f).isNotEmpty).length,
            );
          }(),
      ];

  /// The range of equal length right before [range].
  static DateRange previous(DateRange range) =>
      DateRange(range.from.addDays(-range.from.daysUntil(range.to)), range.from);
}
