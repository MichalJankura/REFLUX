import 'recipe.dart';

abstract class RecipeRepository {
  Stream<List<Recipe>> watchRecipes();
  Future<List<Recipe>> getRecipes();
  Future<Recipe?> getRecipeById(String id);
  Future<void> saveRecipe(Recipe recipe);
  Future<void> saveRecipes(List<Recipe> recipes);
  Future<void> saveUserData(String recipeId, RecipeUserData data);
  Future<void> deleteRecipe(String id);
}
