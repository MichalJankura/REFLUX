import '../../../core/utils/ids.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/ingredient.dart';
import '../../recipes/domain/recipe.dart';
import 'meal.dart';

/// Builds unsaved diary entries from other sources.
abstract final class MealFactory {
  static Meal blank({DateTime? at, MealCategory? category}) {
    final now = DateTime.now();
    final time = at ?? now;
    return Meal(
      id: newId(),
      name: '',
      consumedAt: time,
      category: category ?? MealCategory.forTime(time),
      createdAt: now,
      updatedAt: now,
    );
  }

  static Meal fromRecipe(
    Recipe recipe, {
    double servings = 1,
    DateTime? at,
    MealCategory? category,
    MealSource source = MealSource.recipe,
  }) {
    final now = DateTime.now();
    final time = at ?? now;
    return Meal(
      id: newId(),
      name: recipe.title,
      consumedAt: time,
      category: category ?? MealCategory.forTime(time),
      ingredients: withNewIds(recipe.ingredients.scaled(servings / recipe.servings)),
      preparationMethod: recipe.preparationMethod,
      photoPath: recipe.imagePath,
      recipeId: recipe.id,
      source: source,
      createdAt: now,
      updatedAt: now,
    );
  }

  /// "Eat again": same content, new identity, current time.
  static Meal repeat(Meal meal) {
    final now = DateTime.now();
    return meal.copyWith(
      id: newId(),
      consumedAt: now,
      category: MealCategory.forTime(now),
      ingredients: withNewIds(meal.ingredients),
      source: MealSource.repeat,
      recognition: () => null,
      notes: '',
      isDemo: false,
      createdAt: now,
      updatedAt: now,
    );
  }

  static List<Ingredient> withNewIds(List<Ingredient> items) =>
      [for (final i in items) i.copyWith(id: newId())];
}
