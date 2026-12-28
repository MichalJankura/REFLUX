import '../../../core/l10n/tr.dart';
import '../../../shared/models/nutrition.dart';
import '../../food_diary/domain/meal.dart';
import '../../symptoms/domain/symptom.dart';
import 'meal_factor.dart';

/// Half-open range of whole local days.
class DateRange {
  const DateRange(this.from, this.to);

  final DateTime from;

  /// Exclusive.
  final DateTime to;

  bool contains(DateTime d) => !d.isBefore(from) && d.isBefore(to);

  @override
  bool operator ==(Object other) =>
      other is DateRange && other.from == from && other.to == to;

  @override
  int get hashCode => Object.hash(from, to);
}

class AnalyticsFilter {
  const AnalyticsFilter({required this.range, this.symptomTypeIds = const {}, this.factor});

  final DateRange range;

  /// Empty means all symptoms.
  final Set<String> symptomTypeIds;

  /// Restricts to meals with this property and the symptoms that followed.
  final MealFactor? factor;

  AnalyticsFilter withRange(DateRange range) =>
      AnalyticsFilter(range: range, symptomTypeIds: symptomTypeIds, factor: factor);
}

/// How much weight an observation can carry.
enum EvidenceLevel {
  insufficient('Málo údajov'),
  limited('Obmedzené údaje'),
  fair('Viac údajov');

  const EvidenceLevel(this._label);

  final String _label;

  String get label => tr(_label);

  static const limitedFrom = 5;
  static const fairFrom = 20;

  static EvidenceLevel of(int observations) => observations < limitedFrom
      ? insufficient
      : observations < fairFrom
          ? limited
          : fair;
}

/// Average and count of symptoms in one slot (hour or day).
class IntensityPoint {
  const IntensityPoint({required this.entries, this.hour = 0, this.day});

  final int hour;
  final DateTime? day;
  final List<SymptomEntry> entries;

  int get count => entries.length;

  double? get average => entries.isEmpty
      ? null
      : entries.fold(0, (sum, e) => sum + e.intensity) / entries.length;

  int? get maximum => entries.isEmpty
      ? null
      : entries.map((e) => e.intensity).reduce((a, b) => a > b ? a : b);
}

class SymptomFrequency {
  const SymptomFrequency({
    required this.typeId,
    required this.name,
    required this.entries,
  });

  final String typeId;
  final String name;
  final List<SymptomEntry> entries;

  int get count => entries.length;

  double get average => entries.fold(0, (sum, e) => sum + e.intensity) / entries.length;
}

/// Co-occurrence of a factor with symptoms, next to meals without the factor.
class Association {
  const Association({
    required this.factor,
    required this.withFactor,
    required this.withFactorFollowed,
    required this.others,
    required this.othersFollowed,
    required this.meals,
  });

  final MealFactor factor;
  final int withFactor;
  final int withFactorFollowed;
  final int others;
  final int othersFollowed;

  /// Meals with the factor that were followed by a symptom.
  final List<Meal> meals;

  double get rate => withFactor == 0 ? 0 : withFactorFollowed / withFactor;
  double get otherRate => others == 0 ? 0 : othersFollowed / others;
  double get difference => rate - otherRate;

  /// Limited by the smaller of the two compared groups, and by how often
  /// symptoms occurred at all: a few events say little however many meals.
  EvidenceLevel get evidence {
    final level = EvidenceLevel.of(withFactor < others ? withFactor : others);
    return level == EvidenceLevel.fair && withFactorFollowed + othersFollowed < 10
        ? EvidenceLevel.limited
        : level;
  }
}

class OnsetBucket {
  const OnsetBucket({required this.fromMinutes, required this.toMinutes, required this.links});

  final int fromMinutes;
  final int toMinutes;
  final List<MealSymptomLink> links;
}

/// A symptom and the last meal before it.
class MealSymptomLink {
  const MealSymptomLink({required this.meal, required this.symptom});

  final Meal meal;
  final SymptomEntry symptom;

  Duration get delay => symptom.startedAt.difference(meal.consumedAt);
}

class NutrientComparison {
  const NutrientComparison({
    required this.nutrient,
    required this.followed,
    required this.followedCount,
    required this.others,
    required this.othersCount,
  });

  final Nutrient nutrient;

  /// Average per meal; null when no meal in the group has a known value.
  final double? followed;
  final int followedCount;
  final double? others;
  final int othersCount;
}

class PeriodStats {
  const PeriodStats({
    required this.range,
    required this.mealCount,
    required this.symptomCount,
    required this.averageIntensity,
    required this.loggedDays,
    required this.symptomDays,
  });

  final DateRange range;
  final int mealCount;
  final int symptomCount;
  final double? averageIntensity;

  /// Days with at least one record of any kind.
  final int loggedDays;
  final int symptomDays;

  int get calmDays => loggedDays - symptomDays;

  double get symptomsPerLoggedDay => loggedDays == 0 ? 0 : symptomCount / loggedDays;
}

/// Share of meals with a factor followed by symptoms in one week.
class TolerancePoint {
  const TolerancePoint({required this.weekStart, required this.meals, required this.followed});

  final DateTime weekStart;
  final List<Meal> meals;
  final int followed;

  double? get rate => meals.isEmpty ? null : followed / meals.length;
}
