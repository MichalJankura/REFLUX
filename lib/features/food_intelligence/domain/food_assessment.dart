import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/ingredient.dart';
import '../../../shared/models/nutrition.dart';
import '../../profile/domain/user_profile.dart';

/// Working thresholds of the app. They only decide when a property is worth
/// mentioning and are always shown to the user; they are not medical limits.
abstract final class RefluxThresholds {
  static const mealFatG = 25.0;
  static const mealSaturatedFatG = 10.0;
  static const mealPortionG = 700.0;
  static const mealFiberG = 10.0;
  static const mealCaffeineMg = 1.0;
  static const attentionCount = 2;
}

enum FindingStatus { present, absent, unknown }

/// One row of the assessment, always with its reason.
class PropertyFinding {
  const PropertyFinding({
    required this.key,
    required this.label,
    required this.status,
    required this.explanation,
    this.isPersonalTrigger = false,
    this.isInformational = false,
  });

  final String key;
  final String label;
  final FindingStatus status;
  final String explanation;
  final bool isPersonalTrigger;

  /// Shown for context but not counted (fibre).
  final bool isInformational;
}

enum AssessmentLevel {
  personalTrigger('Obsahuje tvoj známy spúšťač'),
  attention('Viac vlastností na zváženie'),
  incomplete('Neúplné údaje'),
  low('Málo sledovaných vlastností');

  const AssessmentLevel(this._label);

  final String _label;

  String get label => tr(_label);
}

class FoodAssessment {
  const FoodAssessment({
    required this.findings,
    required this.personalTriggers,
    required this.hasUnknowns,
  });

  final List<PropertyFinding> findings;

  /// Names of matched triggers from the profile.
  final List<String> personalTriggers;
  final bool hasUnknowns;

  List<PropertyFinding> get present =>
      findings.where((f) => f.status == FindingStatus.present && !f.isInformational).toList();

  /// Personal triggers first, then the number of findings. Missing data wins
  /// over "low" so the app never reassures without knowing.
  AssessmentLevel get level {
    if (personalTriggers.isNotEmpty) return AssessmentLevel.personalTrigger;
    if (present.length >= RefluxThresholds.attentionCount) return AssessmentLevel.attention;
    if (hasUnknowns) return AssessmentLevel.incomplete;
    return AssessmentLevel.low;
  }

  String get summary {
    final names = present.map((f) => f.label.toLowerCase()).join(', ');
    final base = switch (level) {
      AssessmentLevel.personalTrigger =>
        tr('V profile máš ako spúšťač uvedené: {t}.', {'t': personalTriggers.join(', ')}),
      AssessmentLevel.attention || AssessmentLevel.incomplete || AssessmentLevel.low =>
        present.isEmpty
            ? tr('V známych údajoch sa nenašla žiadna zo sledovaných vlastností.')
            : tr('Zistené vlastnosti: {p}.', {'p': names}),
    };
    return hasUnknowns ? '$base ${tr('Niektoré údaje chýbajú alebo sú neisté, hodnotenie nie je úplné.')}' : base;
  }
}

/// Lists properties of a meal that some people with reflux watch.
///
/// It is a transparent checklist, not a score: every finding says which
/// ingredient or value it comes from.
abstract final class FoodPropertyEvaluator {
  static FoodAssessment evaluate(
    List<Ingredient> ingredients, {
    PreparationMethod? preparation,
    UserProfile? profile,
  }) {
    final nutrition = ingredients.nutrition;
    final triggers = profile?.triggerTraits ?? const <FoodTrait>{};
    final traitUnknown = ingredients.where((i) => !i.traitsKnown).map((i) => i.name).toList();

    PropertyFinding nutrient(Nutrient n, String key, String label, double limit,
        {bool informational = false}) {
      final value = nutrition[n];
      final partial = ingredients.isEmpty || nutrition.isPartial(n);
      final shown = '${Fmt.number(value, decimals: n.decimals)} ${n.unit}';
      final limitText = '${Fmt.number(limit)} ${n.unit}';
      if (value != null && value >= limit) {
        return PropertyFinding(
          key: key,
          label: label,
          status: FindingStatus.present,
          isInformational: informational,
          explanation: tr('{v} v porcii, aplikácia upozorňuje od {l}.', {'v': shown, 'l': limitText}),
        );
      }
      if (partial) {
        return PropertyFinding(
          key: key,
          label: label,
          status: FindingStatus.unknown,
          isInformational: informational,
          explanation: tr('Hodnota nie je známa pre všetky ingrediencie.'),
        );
      }
      return PropertyFinding(
        key: key,
        label: label,
        status: FindingStatus.absent,
        isInformational: informational,
        explanation: tr('{v} v porcii, menej než {l}.', {'v': shown, 'l': limitText}),
      );
    }

    PropertyFinding trait(FoodTrait t) {
      final sources = {
        for (final i in ingredients)
          if (i.traits.contains(t)) i.isUncertain ? tr('{n} (neisté)', {'n': i.name}) : i.name,
      };
      if (sources.isNotEmpty) {
        final caffeine = t == FoodTrait.caffeine ? nutrition[Nutrient.caffeine] : null;
        return PropertyFinding(
          key: t.name,
          label: t.label,
          status: FindingStatus.present,
          isPersonalTrigger: triggers.contains(t),
          explanation: [
            tr('Zdroj: {s}.', {'s': sources.join(', ')}),
            if (caffeine != null) tr('Približne {mg} mg kofeínu.', {'mg': Fmt.number(caffeine, decimals: 0)}),
          ].join(' '),
        );
      }
      return traitUnknown.isEmpty && ingredients.isNotEmpty
          ? PropertyFinding(
              key: t.name,
              label: t.label,
              status: FindingStatus.absent,
              explanation: tr('V ingredienciách sa nenachádza.'),
            )
          : PropertyFinding(
              key: t.name,
              label: t.label,
              status: FindingStatus.unknown,
              explanation: traitUnknown.isEmpty
                  ? tr('Jedlo nemá zadané ingrediencie.')
                  : tr('Zloženie nie je známe: {s}.', {'s': traitUnknown.join(', ')}),
            );
    }

    PropertyFinding portion() {
      final total = ingredients.totalBaseAmount;
      final label = tr('Veľká porcia');
      final shown = '${Fmt.number(total, decimals: 0)} g/ml';
      if (total >= RefluxThresholds.mealPortionG) {
        return PropertyFinding(
          key: 'portion',
          label: label,
          status: FindingStatus.present,
          explanation: tr('Spolu {v} vrátane nápojov, aplikácia upozorňuje od {l} g/ml.', {
            'v': shown,
            'l': Fmt.number(RefluxThresholds.mealPortionG, decimals: 0),
          }),
        );
      }
      final unknown = ingredients.isEmpty || ingredients.hasUnknownAmount;
      return PropertyFinding(
        key: 'portion',
        label: label,
        status: unknown ? FindingStatus.unknown : FindingStatus.absent,
        explanation: unknown
            ? tr('Množstvo nie je zadané pri všetkých ingredienciách.')
            : tr('Spolu {v}.', {'v': shown}),
      );
    }

    final findings = [
      nutrient(Nutrient.fat, 'fat', tr('Viac tuku'), RefluxThresholds.mealFatG),
      nutrient(Nutrient.saturatedFat, 'saturatedFat', tr('Viac nasýtených tukov'),
          RefluxThresholds.mealSaturatedFatG),
      for (final t in FoodTrait.values) trait(t),
      portion(),
      if (preparation == PreparationMethod.fried)
        PropertyFinding(
          key: 'fried',
          label: tr('Vyprážanie'),
          status: FindingStatus.present,
          explanation: tr('Zvolený spôsob prípravy je vyprážanie.'),
        ),
      nutrient(Nutrient.fiber, 'fiber', tr('Viac vlákniny'), RefluxThresholds.mealFiberG,
          informational: true),
    ];

    final triggerFoods = profile?.triggerFoodIds ?? const <String>{};
    return FoodAssessment(
      findings: findings,
      personalTriggers: {
        for (final i in ingredients)
          if (i.foodId != null && triggerFoods.contains(i.foodId)) i.name,
        for (final f in findings)
          if (f.isPersonalTrigger) f.label,
      }.toList(),
      // An ingredient that may not have been there makes the picture incomplete.
      hasUnknowns: findings.any((f) => f.status == FindingStatus.unknown) ||
          ingredients.any((i) => i.isUncertain),
    );
  }
}
