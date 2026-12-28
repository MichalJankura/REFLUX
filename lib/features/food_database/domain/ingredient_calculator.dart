import '../../../core/utils/ids.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/ingredient.dart';
import '../../../shared/models/nutrition.dart';
import 'food.dart';

/// Turns "150 g of oats" into an [Ingredient] with computed nutrition.
abstract final class IngredientCalculator {
  /// Converts [amount] to the unit the food's nutrition is based on.
  ///
  /// Returns null when the conversion needs a density or piece weight the food
  /// does not have. The result is then shown as unknown rather than guessed.
  static double? toBaseAmount(Food food, double amount, MeasureUnit unit) {
    final perMl = food.basis == NutritionBasis.per100ml;
    double? fromGrams(double g) =>
        !perMl ? g : (food.density == null ? null : g / food.density!);
    double? fromMl(double ml) =>
        perMl ? ml : (food.density == null ? null : ml * food.density!);

    return switch (unit) {
      MeasureUnit.gram => fromGrams(amount),
      MeasureUnit.kilogram => fromGrams(amount * 1000),
      MeasureUnit.milliliter => fromMl(amount),
      MeasureUnit.liter => fromMl(amount * 1000),
      MeasureUnit.piece => food.pieceGrams == null ? null : food.pieceGrams! * amount,
    };
  }

  static Ingredient fromFood(Food food, double? amount, MeasureUnit unit, {String? id}) {
    final base = amount == null ? null : toBaseAmount(food, amount, unit);
    return Ingredient(
      id: id ?? newId(),
      foodId: food.id,
      name: food.name,
      amount: amount,
      unit: unit,
      baseAmount: base,
      nutrition: base == null ? Nutrition.unknown : food.nutrition.scale(base / 100),
      traits: food.traits,
      traitsKnown: food.traitsKnown,
      allergens: food.allergens,
    );
  }

  /// Ingredient that has no match in the database.
  static Ingredient unknown(String name, double? amount, MeasureUnit unit) =>
      Ingredient(id: newId(), name: name, amount: amount, unit: unit);

  /// Units that can actually be computed for [food], best default first.
  static List<MeasureUnit> unitsFor(Food food) {
    final perMl = food.basis == NutritionBasis.per100ml;
    final mass = [MeasureUnit.gram, MeasureUnit.kilogram];
    final volume = [MeasureUnit.milliliter, MeasureUnit.liter];
    return [
      if (perMl) ...volume else ...mass,
      if (food.density != null) ...(perMl ? mass : volume),
      if (food.pieceGrams != null) MeasureUnit.piece,
    ];
  }
}
