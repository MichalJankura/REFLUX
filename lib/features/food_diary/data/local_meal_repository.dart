import 'package:drift/drift.dart';

import '../../../data/database/app_database.dart';
import '../../../data/database/mappers.dart';
import '../../../data/database/repository_support.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/ingredient.dart';
import '../domain/meal.dart';
import '../domain/meal_recognition.dart';
import '../domain/meal_repository.dart';

class LocalMealRepository implements MealRepository {
  LocalMealRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Meal>> watchMeals() =>
      _db.watchTables([_db.meals, _db.mealIngredients], getMeals);

  @override
  Future<List<Meal>> getMeals() => _load();

  @override
  Future<Meal?> getMealById(String id) async => (await _load(id: id)).firstOrNull;

  Future<List<Meal>> _load({String? id}) async {
    final query = _db.select(_db.meals)
      ..where((t) => t.deletedAt.isNull() & (id == null ? const Constant(true) : t.id.equals(id)))
      ..orderBy([(t) => OrderingTerm.desc(t.consumedAt)]);
    final ingredientQuery = _db.select(_db.mealIngredients)
      ..where((t) => id == null ? const Constant(true) : t.mealId.equals(id))
      ..orderBy([(t) => OrderingTerm(expression: t.position)]);
    final rows = await query.get();
    final ingredients = groupIngredients(
      await ingredientQuery.get(),
      parentId: (r) => r.mealId,
      toDomain: (r) => r.toDomain(),
    );
    return [for (final row in rows) _toDomain(row, ingredients[row.id] ?? const [])];
  }

  @override
  Future<void> saveMeal(Meal meal) => saveMeals([meal]);

  @override
  Future<void> saveMeals(List<Meal> meals) => guardStorage(
        () => _db.batch((b) {
          for (final meal in meals) {
            final row = FullRow(_toRow(meal));
            b
              ..insert(_db.meals, row, onConflict: DoUpdate((_) => row))
              ..deleteWhere(_db.mealIngredients, (t) => t.mealId.equals(meal.id));
            for (final (index, ingredient) in meal.ingredients.indexed) {
              b.insert(
                _db.mealIngredients,
                RawValuesInsertable<MealIngredientRow>(ingredientColumns(
                  ingredient,
                  index,
                  parentColumn: 'meal_id',
                  parentId: meal.id,
                )),
              );
            }
          }
        }),
      );

  @override
  Future<void> deleteMeal(String id) => guardStorage(() => _db.transaction(() async {
        final now = DateTime.now().toUtc();
        await (_db.update(_db.meals)..where((t) => t.id.equals(id)))
            .write(MealsCompanion(deletedAt: Value(now), updatedAt: Value(now)));
        // A plan that pointed at this record becomes open again.
        await (_db.update(_db.plannedMeals)..where((t) => t.consumedMealId.equals(id)))
            .write(PlannedMealsCompanion(
          consumedMealId: const Value(null),
          updatedAt: Value(now),
        ));
      }));

  Meal _toDomain(MealRow r, List<Ingredient> ingredients) => Meal(
        id: r.id,
        name: r.name,
        consumedAt: r.consumedAt.toLocal(),
        category: enumByName(MealCategory.values, r.category, MealCategory.other),
        ingredients: ingredients,
        portionSize: enumByName(PortionSize.values, r.portionSize, PortionSize.normal),
        preparationMethod: enumByNameOrNull(PreparationMethod.values, r.preparationMethod),
        photoPath: r.photoPath,
        notes: r.notes,
        recipeId: r.recipeId,
        source: enumByName(MealSource.values, r.source, MealSource.manual),
        recognition: MealRecognition.decode(r.recognition),
        isDemo: r.isDemo,
        createdAt: r.createdAt.toLocal(),
        updatedAt: r.updatedAt.toLocal(),
      );

  MealRow _toRow(Meal m) => MealRow(
        id: m.id,
        name: m.name,
        consumedAt: m.consumedAt.toUtc(),
        category: m.category.name,
        portionSize: m.portionSize.name,
        preparationMethod: m.preparationMethod?.name,
        photoPath: m.photoPath,
        notes: m.notes,
        recipeId: m.recipeId,
        source: m.source.name,
        recognition: m.recognition?.encode(),
        isDemo: m.isDemo,
        createdAt: m.createdAt.toUtc(),
        updatedAt: m.updatedAt.toUtc(),
      );
}
