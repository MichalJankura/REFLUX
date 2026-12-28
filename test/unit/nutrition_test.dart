import 'package:flutter_test/flutter_test.dart';
import 'package:reflux_diary/features/food_database/domain/food.dart';
import 'package:reflux_diary/features/food_database/domain/ingredient_calculator.dart';
import 'package:reflux_diary/features/food_diary/domain/meal.dart';
import 'package:reflux_diary/shared/models/food_enums.dart';
import 'package:reflux_diary/shared/models/ingredient.dart';
import 'package:reflux_diary/shared/models/nutrition.dart';

import '../support/builders.dart';

void main() {
  group('unit conversion', () {
    test('mass and pieces', () {
      final egg = food('Vajce', pieceGrams: 55);
      expect(IngredientCalculator.toBaseAmount(egg, 2, MeasureUnit.piece), 110);
      expect(IngredientCalculator.toBaseAmount(egg, 0.5, MeasureUnit.kilogram), 500);
    });

    test('volume needs a density', () {
      final oil = food('Olej', density: 0.92);
      expect(IngredientCalculator.toBaseAmount(oil, 10, MeasureUnit.milliliter), closeTo(9.2, 1e-9));
      expect(IngredientCalculator.toBaseAmount(food('Múka'), 10, MeasureUnit.milliliter), isNull);
    });

    test('mass of a drink listed per 100 ml', () {
      final milk = food('Mlieko', basis: NutritionBasis.per100ml, density: 1.03);
      expect(IngredientCalculator.toBaseAmount(milk, 103, MeasureUnit.gram), closeTo(100, 1e-9));
      expect(IngredientCalculator.toBaseAmount(milk, 0.25, MeasureUnit.liter), 250);
    });

    test('every offered unit can be computed', () {
      final f = food('Jogurt', pieceGrams: 150, density: 1.05);
      for (final unit in IngredientCalculator.unitsFor(f)) {
        expect(IngredientCalculator.toBaseAmount(f, 1, unit), isNotNull, reason: unit.name);
      }
    });
  });

  test('nutrition scales with the amount', () {
    final i = IngredientCalculator.fromFood(
      food('Ovos', values: nutrition(kcal: 370, fat: 7)),
      50,
      MeasureUnit.gram,
    );
    expect(i.nutrition[Nutrient.kcal], 185);
    expect(i.nutrition[Nutrient.fat], 3.5);
  });

  test('an amount that cannot be converted gives unknown, not zero', () {
    final i = IngredientCalculator.fromFood(food('Ovos'), 2, MeasureUnit.piece);
    expect(i.baseAmount, isNull);
    expect(i.nutrition.isEmpty, isTrue);
  });

  test('missing values make the sum partial', () {
    final sum = NutritionSummary.sum([nutrition(kcal: 200), Nutrition.unknown]);
    expect(sum[Nutrient.kcal], 200);
    expect(sum.isPartial(Nutrient.kcal), isTrue);
    expect(sum.isComplete, isFalse);
    expect(NutritionSummary.sum([nutrition()]).isComplete, isTrue);
    expect(NutritionSummary.sum([]).isComplete, isFalse);
  });

  test('recipe values are per serving', () {
    final r = recipe('Kaša', servings: 4, ingredients: [
      ingredient('Ovos', values: nutrition(kcal: 800)),
    ]);
    expect(r.nutritionPerServing[Nutrient.kcal], 200);
    expect(r.ingredientsPerServing.totalBaseAmount, 25);
  });

  test('clearing optional fields of a meal works', () {
    final m = meal(created, photo: 'a.jpg').copyWith(photoPath: () => null);
    expect(m.photoPath, isNull);
    expect(m.portionSize, PortionSize.normal);
  });
}
