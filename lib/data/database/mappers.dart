import 'dart:convert';

import 'package:drift/drift.dart';

import '../../shared/models/food_enums.dart';
import '../../shared/models/ingredient.dart';
import '../../shared/models/nutrition.dart';
import 'app_database.dart';

// Shared conversions between drift rows and domain models.

String encodeStrings(Iterable<String> values) => jsonEncode(values.toList());

List<String> decodeStrings(String json) {
  try {
    return (jsonDecode(json) as List).whereType<String>().toList();
  } on FormatException {
    return const [];
  }
}

String encodeEnums(Iterable<Enum> values) => encodeStrings(values.map((e) => e.name));

Set<T> decodeEnums<T extends Enum>(List<T> all, String json) => {
      for (final name in decodeStrings(json))
        ?enumByNameOrNull(all, name),
    };

Nutrition nutritionFrom({
  double? kcal,
  double? protein,
  double? carbs,
  double? sugars,
  double? fat,
  double? saturatedFat,
  double? fiber,
  double? salt,
  double? caffeine,
}) =>
    Nutrition({
      Nutrient.kcal: ?kcal,
      Nutrient.protein: ?protein,
      Nutrient.carbs: ?carbs,
      Nutrient.sugars: ?sugars,
      Nutrient.fat: ?fat,
      Nutrient.saturatedFat: ?saturatedFat,
      Nutrient.fiber: ?fiber,
      Nutrient.salt: ?salt,
      Nutrient.caffeine: ?caffeine,
    });

/// Column values for the ingredient tables, which share one shape.
Map<String, Expression> ingredientColumns(
  Ingredient i,
  int position, {
  required String parentColumn,
  required String parentId,
}) =>
    {
      'id': Variable(i.id),
      parentColumn: Variable(parentId),
      'position': Variable(position),
      'food_id': Variable(i.foodId),
      'name': Variable(i.name),
      'amount': Variable(i.amount),
      'unit': Variable(i.unit.name),
      'base_amount': Variable(i.baseAmount),
      'traits': Variable(encodeEnums(i.traits)),
      'traits_known': Variable(i.traitsKnown),
      'allergens': Variable(encodeEnums(i.allergens)),
      'is_uncertain': Variable(i.isUncertain),
      'kcal': Variable(i.nutrition[Nutrient.kcal]),
      'protein': Variable(i.nutrition[Nutrient.protein]),
      'carbs': Variable(i.nutrition[Nutrient.carbs]),
      'sugars': Variable(i.nutrition[Nutrient.sugars]),
      'fat': Variable(i.nutrition[Nutrient.fat]),
      'saturated_fat': Variable(i.nutrition[Nutrient.saturatedFat]),
      'fiber': Variable(i.nutrition[Nutrient.fiber]),
      'salt': Variable(i.nutrition[Nutrient.salt]),
      'caffeine': Variable(i.nutrition[Nutrient.caffeine]),
    };

Ingredient _ingredient({
  required String id,
  required String? foodId,
  required String name,
  required double? amount,
  required String unit,
  required double? baseAmount,
  required String traits,
  required bool traitsKnown,
  required String allergens,
  required bool isUncertain,
  required Nutrition nutrition,
}) =>
    Ingredient(
      id: id,
      foodId: foodId,
      name: name,
      amount: amount,
      unit: enumByName(MeasureUnit.values, unit, MeasureUnit.gram),
      baseAmount: baseAmount,
      traits: decodeEnums(FoodTrait.values, traits),
      traitsKnown: traitsKnown,
      allergens: decodeEnums(Allergen.values, allergens),
      isUncertain: isUncertain,
      nutrition: nutrition,
    );

extension MealIngredientRowX on MealIngredientRow {
  Ingredient toDomain() => _ingredient(
        id: id,
        foodId: foodId,
        name: name,
        amount: amount,
        unit: unit,
        baseAmount: baseAmount,
        traits: traits,
        traitsKnown: traitsKnown,
        allergens: allergens,
        isUncertain: isUncertain,
        nutrition: nutritionFrom(
          kcal: kcal,
          protein: protein,
          carbs: carbs,
          sugars: sugars,
          fat: fat,
          saturatedFat: saturatedFat,
          fiber: fiber,
          salt: salt,
          caffeine: caffeine,
        ),
      );
}

extension RecipeIngredientRowX on RecipeIngredientRow {
  Ingredient toDomain() => _ingredient(
        id: id,
        foodId: foodId,
        name: name,
        amount: amount,
        unit: unit,
        baseAmount: baseAmount,
        traits: traits,
        traitsKnown: traitsKnown,
        allergens: allergens,
        isUncertain: isUncertain,
        nutrition: nutritionFrom(
          kcal: kcal,
          protein: protein,
          carbs: carbs,
          sugars: sugars,
          fat: fat,
          saturatedFat: saturatedFat,
          fiber: fiber,
          salt: salt,
          caffeine: caffeine,
        ),
      );
}

extension PlannedMealIngredientRowX on PlannedMealIngredientRow {
  Ingredient toDomain() => _ingredient(
        id: id,
        foodId: foodId,
        name: name,
        amount: amount,
        unit: unit,
        baseAmount: baseAmount,
        traits: traits,
        traitsKnown: traitsKnown,
        allergens: allergens,
        isUncertain: isUncertain,
        nutrition: nutritionFrom(
          kcal: kcal,
          protein: protein,
          carbs: carbs,
          sugars: sugars,
          fat: fat,
          saturatedFat: saturatedFat,
          fiber: fiber,
          salt: salt,
          caffeine: caffeine,
        ),
      );
}

/// Groups child rows by parent, keeping their stored order.
Map<String, List<Ingredient>> groupIngredients<R>(
  List<R> rows, {
  required String Function(R) parentId,
  required Ingredient Function(R) toDomain,
}) {
  final result = <String, List<Ingredient>>{};
  for (final row in rows) {
    result.putIfAbsent(parentId(row), () => []).add(toDomain(row));
  }
  return result;
}
