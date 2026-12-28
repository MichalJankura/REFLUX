import 'package:drift/drift.dart';

import '../../../data/database/app_database.dart';
import '../../../data/database/mappers.dart';
import '../../../data/database/repository_support.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/ingredient.dart';
import '../domain/recipe.dart';
import '../domain/recipe_repository.dart';

class LocalRecipeRepository implements RecipeRepository {
  LocalRecipeRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Recipe>> watchRecipes() => _db.watchTables(
        [_db.recipes, _db.recipeIngredients, _db.recipeUserDataTable],
        getRecipes,
      );

  @override
  Future<List<Recipe>> getRecipes() => _load();

  @override
  Future<Recipe?> getRecipeById(String id) async => (await _load(id: id)).firstOrNull;

  Future<List<Recipe>> _load({String? id}) async {
    final query = _db.select(_db.recipes)
      ..where((t) => t.deletedAt.isNull() & (id == null ? const Constant(true) : t.id.equals(id)))
      ..orderBy([(t) => OrderingTerm(expression: t.title)]);
    final ingredientQuery = _db.select(_db.recipeIngredients)
      ..where((t) => id == null ? const Constant(true) : t.recipeId.equals(id))
      ..orderBy([(t) => OrderingTerm(expression: t.position)]);
    final rows = await query.get();
    final ingredients = groupIngredients(
      await ingredientQuery.get(),
      parentId: (r) => r.recipeId,
      toDomain: (r) => r.toDomain(),
    );
    final userData = {
      for (final r in await _db.select(_db.recipeUserDataTable).get())
        r.recipeId: RecipeUserData(
          isFavorite: r.isFavorite,
          isLiked: r.isLiked,
          rating: r.rating,
          note: r.note,
        ),
    };
    return [
      for (final row in rows)
        _toDomain(
          row,
          ingredients[row.id] ?? const [],
          userData[row.id] ?? const RecipeUserData(),
        ),
    ];
  }

  @override
  Future<void> saveRecipe(Recipe recipe) => saveRecipes([recipe]);

  @override
  Future<void> saveRecipes(List<Recipe> recipes) => guardStorage(
        () => _db.batch((b) {
          for (final recipe in recipes) {
            final row = FullRow(_toRow(recipe));
            b
              ..insert(_db.recipes, row, onConflict: DoUpdate((_) => row))
              ..deleteWhere(_db.recipeIngredients, (t) => t.recipeId.equals(recipe.id));
            for (final (index, ingredient) in recipe.ingredients.indexed) {
              b.insert(
                _db.recipeIngredients,
                RawValuesInsertable<RecipeIngredientRow>(ingredientColumns(
                  ingredient,
                  index,
                  parentColumn: 'recipe_id',
                  parentId: recipe.id,
                )),
              );
            }
          }
        }),
      );

  @override
  Future<void> saveUserData(String recipeId, RecipeUserData data) => guardStorage(
        () => _db.into(_db.recipeUserDataTable).insertOnConflictUpdate(
              FullRow(RecipeUserDataRow(
                recipeId: recipeId,
                isFavorite: data.isFavorite,
                isLiked: data.isLiked,
                rating: data.rating,
                note: data.note,
                updatedAt: DateTime.now().toUtc(),
              )),
            ),
      );

  @override
  Future<void> deleteRecipe(String id) => guardStorage(() async {
        final now = DateTime.now().toUtc();
        await (_db.update(_db.recipes)..where((t) => t.id.equals(id)))
            .write(RecipesCompanion(deletedAt: Value(now), updatedAt: Value(now)));
      });

  Recipe _toDomain(RecipeRow r, List<Ingredient> ingredients, RecipeUserData userData) => Recipe(
        id: r.id,
        title: r.title,
        description: r.description,
        imagePath: r.imagePath,
        ingredients: ingredients,
        steps: decodeStrings(r.steps),
        preparationMinutes: r.preparationMinutes,
        preparationMethod: enumByNameOrNull(PreparationMethod.values, r.preparationMethod),
        servings: r.servings < 1 ? 1 : r.servings,
        category: enumByName(RecipeCategory.values, r.category, RecipeCategory.main),
        author: r.author,
        rating: r.rating,
        likesCount: r.likesCount,
        isCustom: r.isCustom,
        userData: userData,
        createdAt: r.createdAt.toLocal(),
        updatedAt: r.updatedAt.toLocal(),
      );

  RecipeRow _toRow(Recipe r) => RecipeRow(
        id: r.id,
        title: r.title,
        description: r.description,
        imagePath: r.imagePath,
        steps: encodeStrings(r.steps),
        preparationMinutes: r.preparationMinutes,
        preparationMethod: r.preparationMethod?.name,
        servings: r.servings,
        category: r.category.name,
        author: r.author,
        rating: r.rating,
        likesCount: r.likesCount,
        isCustom: r.isCustom,
        createdAt: r.createdAt.toUtc(),
        updatedAt: r.updatedAt.toUtc(),
      );
}
