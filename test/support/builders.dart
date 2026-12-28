import 'package:reflux_diary/features/food_database/domain/food.dart';
import 'package:reflux_diary/features/food_diary/domain/meal.dart';
import 'package:reflux_diary/features/meal_planner/domain/planned_meal.dart';
import 'package:reflux_diary/features/recipes/domain/recipe.dart';
import 'package:reflux_diary/features/symptoms/domain/symptom.dart';
import 'package:reflux_diary/shared/models/food_enums.dart';
import 'package:reflux_diary/shared/models/ingredient.dart';
import 'package:reflux_diary/shared/models/nutrition.dart';

final created = DateTime(2026, 1, 1, 8);
var _id = 0;
String nextId() => 'test-${_id++}';

/// Label nutrients all known; override what the test is about.
Nutrition nutrition({double kcal = 100, double fat = 5, double fiber = 1}) => Nutrition({
      Nutrient.kcal: kcal,
      Nutrient.protein: 5,
      Nutrient.carbs: 10,
      Nutrient.sugars: 2,
      Nutrient.fat: fat,
      Nutrient.saturatedFat: 1,
      Nutrient.fiber: fiber,
      Nutrient.salt: 0.5,
    });

Ingredient ingredient(
  String name, {
  String? foodId,
  double? amount = 100,
  MeasureUnit unit = MeasureUnit.gram,
  Nutrition? values,
  Set<FoodTrait> traits = const {},
  bool traitsKnown = true,
  Set<Allergen> allergens = const {},
}) =>
    Ingredient(
      id: nextId(),
      foodId: foodId ?? 'food-$name',
      name: name,
      amount: amount,
      unit: unit,
      baseAmount: amount,
      nutrition: values ?? nutrition(),
      traits: traits,
      traitsKnown: traitsKnown,
      allergens: allergens,
    );

Meal meal(
  DateTime at, {
  String? id,
  String name = 'Jedlo',
  List<Ingredient>? ingredients,
  bool isDemo = false,
  String? photo,
  String notes = '',
}) =>
    Meal(
      id: id ?? nextId(),
      name: name,
      consumedAt: at,
      category: MealCategory.lunch,
      ingredients: ingredients ?? [ingredient('Ryža')],
      isDemo: isDemo,
      photoPath: photo,
      notes: notes,
      createdAt: created,
      updatedAt: created,
    );

SymptomEntry symptom(
  DateTime at, {
  String? id,
  String type = 'heartburn',
  String name = 'Pálenie záhy',
  int intensity = 5,
  bool isDemo = false,
}) =>
    SymptomEntry(
      id: id ?? nextId(),
      typeId: type,
      typeName: name,
      intensity: intensity,
      startedAt: at,
      isDemo: isDemo,
      createdAt: created,
      updatedAt: created,
    );

Recipe recipe(
  String title, {
  String? id,
  List<Ingredient>? ingredients,
  int servings = 1,
  int? minutes = 20,
  RecipeCategory category = RecipeCategory.main,
  RecipeUserData userData = const RecipeUserData(),
  bool isCustom = false,
}) =>
    Recipe(
      id: id ?? nextId(),
      title: title,
      category: category,
      servings: servings,
      preparationMinutes: minutes,
      ingredients: ingredients ?? [ingredient('Ryža')],
      userData: userData,
      isCustom: isCustom,
      createdAt: created,
      updatedAt: created,
    );

PlannedMeal planned(
  DateTime day, {
  String? id,
  String name = 'Plán',
  MealCategory category = MealCategory.lunch,
  List<Ingredient>? ingredients,
  String? consumedMealId,
  bool isDemo = false,
}) =>
    PlannedMeal(
      id: id ?? nextId(),
      day: day,
      category: category,
      name: name,
      ingredients: ingredients ?? [ingredient('Ryža')],
      consumedMealId: consumedMealId,
      isDemo: isDemo,
      createdAt: created,
      updatedAt: created,
    );

Food food(
  String name, {
  String? id,
  NutritionBasis basis = NutritionBasis.per100g,
  double? pieceGrams,
  double? density,
  Nutrition? values,
  double? ph,
}) =>
    Food(
      id: id ?? 'food-$name',
      name: name,
      category: FoodCategory.other,
      basis: basis,
      pieceGrams: pieceGrams,
      density: density,
      ph: ph,
      nutrition: values ?? nutrition(),
      traitsKnown: true,
      createdAt: created,
      updatedAt: created,
    );
