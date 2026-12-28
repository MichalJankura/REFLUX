import '../../../shared/models/food_enums.dart';
import '../../../shared/models/ingredient.dart';
import '../../../shared/models/nutrition.dart';

/// Intention to eat something. Turning it into a diary entry creates a
/// separate `Meal` and links it through [consumedMealId].
class PlannedMeal {
  const PlannedMeal({
    required this.id,
    required this.day,
    required this.category,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    this.recipeId,
    this.servings = 1,
    this.ingredients = const [],
    this.notes = '',
    this.consumedMealId,
    this.isDemo = false,
  });

  final String id;
  final DateTime day;
  final MealCategory category;
  final String name;
  final String? recipeId;
  final double servings;

  /// Amounts for all [servings] together.
  final List<Ingredient> ingredients;
  final String notes;
  final String? consumedMealId;
  final bool isDemo;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isConsumed => consumedMealId != null;

  NutritionSummary get nutrition => ingredients.nutrition;

  PlannedMeal copyWith({
    DateTime? day,
    MealCategory? category,
    String? name,
    double? servings,
    List<Ingredient>? ingredients,
    String? notes,
    String? Function()? consumedMealId,
    DateTime? updatedAt,
  }) =>
      PlannedMeal(
        id: id,
        day: day ?? this.day,
        category: category ?? this.category,
        name: name ?? this.name,
        recipeId: recipeId,
        servings: servings ?? this.servings,
        ingredients: ingredients ?? this.ingredients,
        notes: notes ?? this.notes,
        consumedMealId: consumedMealId == null ? this.consumedMealId : consumedMealId(),
        isDemo: isDemo,
        createdAt: createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}
