import '../../core/l10n/tr.dart';

enum Nutrient {
  kcal('Energia', 'kcal'),
  protein('Bielkoviny', 'g'),
  carbs('Sacharidy', 'g'),
  sugars('Cukry', 'g'),
  fat('Tuky', 'g'),
  saturatedFat('Nasýtené tuky', 'g'),
  fiber('Vláknina', 'g'),
  salt('Soľ', 'g'),
  caffeine('Kofeín', 'mg');

  const Nutrient(this._label, this.unit);

  final String _label;
  final String unit;

  String get label => tr(_label);

  int get decimals => this == kcal || this == caffeine ? 0 : 1;
}

/// Nutrient amounts. A nutrient that is absent is *unknown*, never zero.
class Nutrition {
  const Nutrition(this.values);

  static const unknown = Nutrition({});

  final Map<Nutrient, double> values;

  double? operator [](Nutrient nutrient) => values[nutrient];

  bool get isEmpty => values.isEmpty;

  /// True when all label nutrients are known. Caffeine is optional because it
  /// is only listed for foods that contain it.
  bool get isComplete =>
      Nutrient.values.where((n) => n != Nutrient.caffeine).every(values.containsKey);

  Nutrition scale(double factor) =>
      Nutrition({for (final e in values.entries) e.key: e.value * factor});

  @override
  bool operator ==(Object other) =>
      other is Nutrition &&
      other.values.length == values.length &&
      values.entries.every((e) => other.values[e.key] == e.value);

  @override
  int get hashCode =>
      Object.hashAllUnordered(values.entries.map((e) => Object.hash(e.key, e.value)));
}

/// Sum over several items that remembers how many items lacked each value, so
/// the UI can say "at least 12 g" instead of pretending the total is exact.
class NutritionSummary {
  const NutritionSummary({
    required this.total,
    required this.missing,
    required this.itemCount,
  });

  factory NutritionSummary.sum(Iterable<Nutrition> items) {
    final total = <Nutrient, double>{};
    final missing = <Nutrient, int>{};
    var count = 0;
    for (final item in items) {
      count++;
      for (final nutrient in Nutrient.values) {
        final value = item[nutrient];
        if (value != null) {
          total[nutrient] = (total[nutrient] ?? 0) + value;
        } else if (nutrient != Nutrient.caffeine) {
          missing[nutrient] = (missing[nutrient] ?? 0) + 1;
        }
      }
    }
    return NutritionSummary(total: Nutrition(total), missing: missing, itemCount: count);
  }

  final Nutrition total;
  final Map<Nutrient, int> missing;
  final int itemCount;

  double? operator [](Nutrient nutrient) => total[nutrient];

  bool isPartial(Nutrient nutrient) => (missing[nutrient] ?? 0) > 0;

  bool get isComplete => itemCount > 0 && missing.isEmpty;

  NutritionSummary scale(double factor) =>
      NutritionSummary(total: total.scale(factor), missing: missing, itemCount: itemCount);
}
