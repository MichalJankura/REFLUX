import '../../../core/l10n/tr.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/ingredient.dart';
import '../../../shared/models/nutrition.dart';
import '../../food_diary/domain/meal.dart';
import '../../food_intelligence/domain/food_assessment.dart';

/// A yes/no property of a meal whose link to symptoms can be observed.
class MealFactor {
  const MealFactor({
    required this.key,
    required this.label,
    required this.phrase,
    required this.matches,
    this.trait,
  });

  final String key;
  final String label;

  /// Completes "ťažkosti po jedlách {phrase}".
  final String phrase;
  final bool Function(Meal) matches;
  final FoodTrait? trait;

  static MealFactor forFood(String foodId, String name) => MealFactor(
        key: 'food:$foodId',
        label: name,
        phrase: tr('s ingredienciou {n}', {'n': name}),
        matches: (m) => m.ingredients.any((i) => i.foodId == foodId),
      );

  static MealFactor forTrait(FoodTrait trait) => MealFactor(
        key: 'trait:${trait.name}',
        label: trait.label,
        phrase: tr('s obsahom {g}', {'g': trait.genitive}),
        trait: trait,
        matches: (m) => m.ingredients.any((i) => i.traits.contains(trait)),
      );

  static final highFat = MealFactor(
    key: 'fat',
    label: tr('Viac tuku'),
    phrase: tr('s vyšším obsahom tuku'),
    matches: (m) =>
        (m.nutritionalValues[Nutrient.fat] ?? 0) >= RefluxThresholds.mealFatG,
  );

  static final largePortion = MealFactor(
    key: 'portion',
    label: tr('Veľká porcia'),
    phrase: tr('s veľkou porciou'),
    matches: (m) =>
        m.portionSize == PortionSize.large ||
        m.ingredients.totalBaseAmount >= RefluxThresholds.mealPortionG,
  );

  static final lateMeal = MealFactor(
    key: 'late',
    label: tr('Jedlo po 20:00'),
    phrase: tr('zjedených po 20:00'),
    matches: (m) => m.consumedAt.hour >= 20,
  );

  static List<MealFactor> get all =>
      [highFat, largePortion, lateMeal, for (final t in FoodTrait.values) forTrait(t)];
}
