import 'food_enums.dart';
import 'nutrition.dart';

/// One component of a meal, recipe or planned meal.
///
/// Nutrition and traits are a snapshot for the given [amount], so editing a
/// food later never rewrites what was already eaten.
class Ingredient {
  const Ingredient({
    required this.id,
    required this.name,
    required this.unit,
    this.foodId,
    this.amount,
    this.baseAmount,
    this.nutrition = Nutrition.unknown,
    this.traits = const {},
    this.traitsKnown = false,
    this.allergens = const {},
    this.isUncertain = false,
  });

  final String id;

  /// Null when the ingredient is not in the food database.
  final String? foodId;
  final String name;
  final double? amount;
  final MeasureUnit unit;

  /// [amount] converted to grams or millilitres; null when not convertible.
  final double? baseAmount;
  final Nutrition nutrition;
  final Set<FoodTrait> traits;

  /// False means "we do not know", which is different from "has none".
  final bool traitsKnown;
  final Set<Allergen> allergens;

  /// The user is not sure it was in the dish. It still counts, but findings
  /// that rest on it say so.
  final bool isUncertain;

  Ingredient copyWith({
    String? id,
    double? amount,
    double? baseAmount,
    Nutrition? nutrition,
    bool? isUncertain,
  }) =>
      Ingredient(
        id: id ?? this.id,
        foodId: foodId,
        name: name,
        amount: amount ?? this.amount,
        unit: unit,
        baseAmount: baseAmount ?? this.baseAmount,
        nutrition: nutrition ?? this.nutrition,
        traits: traits,
        traitsKnown: traitsKnown,
        allergens: allergens,
        isUncertain: isUncertain ?? this.isUncertain,
      );

  /// Same ingredient for a different number of servings.
  Ingredient scale(double factor) => copyWith(
        amount: amount == null ? null : amount! * factor,
        baseAmount: baseAmount == null ? null : baseAmount! * factor,
        nutrition: nutrition.scale(factor),
      );
}

extension IngredientList on List<Ingredient> {
  NutritionSummary get nutrition => NutritionSummary.sum(map((i) => i.nutrition));

  Set<FoodTrait> get traits => {for (final i in this) ...i.traits};

  Set<Allergen> get allergens => {for (final i in this) ...i.allergens};

  bool get traitsKnown => isNotEmpty && every((i) => i.traitsKnown);

  /// Known mass/volume of the portion; [hasUnknownAmount] tells if it is partial.
  double get totalBaseAmount => fold(0, (sum, i) => sum + (i.baseAmount ?? 0));

  bool get hasUnknownAmount => any((i) => i.baseAmount == null);

  List<Ingredient> scaled(double factor) => [for (final i in this) i.scale(factor)];
}
