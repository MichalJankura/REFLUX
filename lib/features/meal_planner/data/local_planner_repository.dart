import 'package:drift/drift.dart';

import '../../../core/extensions/date_time_x.dart';
import '../../../data/database/app_database.dart';
import '../../../data/database/mappers.dart';
import '../../../data/database/repository_support.dart';
import '../../../shared/models/food_enums.dart';
import '../domain/planned_meal.dart';
import '../domain/planner_repository.dart';
import '../domain/shopping_list.dart';

class LocalPlannerRepository implements PlannerRepository {
  LocalPlannerRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<PlannedMeal>> watchPlannedMeals() =>
      _db.watchTables([_db.plannedMeals, _db.plannedMealIngredients], getPlannedMeals);

  @override
  Future<List<PlannedMeal>> getPlannedMeals() async {
    final rows = await (_db.select(_db.plannedMeals)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([
            (t) => OrderingTerm(expression: t.day),
            (t) => OrderingTerm(expression: t.createdAt),
          ]))
        .get();
    final ingredients = groupIngredients(
      await (_db.select(_db.plannedMealIngredients)
            ..orderBy([(t) => OrderingTerm(expression: t.position)]))
          .get(),
      parentId: (r) => r.plannedMealId,
      toDomain: (r) => r.toDomain(),
    );
    return [
      for (final r in rows)
        PlannedMeal(
          id: r.id,
          day: dayFromKey(r.day),
          category: enumByName(MealCategory.values, r.category, MealCategory.lunch),
          name: r.name,
          recipeId: r.recipeId,
          servings: r.servings,
          ingredients: ingredients[r.id] ?? const [],
          notes: r.notes,
          consumedMealId: r.consumedMealId,
          isDemo: r.isDemo,
          createdAt: r.createdAt.toLocal(),
          updatedAt: r.updatedAt.toLocal(),
        ),
    ];
  }

  @override
  Future<void> savePlannedMeal(PlannedMeal meal) => savePlannedMeals([meal]);

  @override
  Future<void> savePlannedMeals(List<PlannedMeal> meals) => guardStorage(
        () => _db.batch((b) {
          for (final meal in meals) {
            final row = FullRow(_toRow(meal));
            b
              ..insert(_db.plannedMeals, row, onConflict: DoUpdate((_) => row))
              ..deleteWhere(
                _db.plannedMealIngredients,
                (t) => t.plannedMealId.equals(meal.id),
              );
            for (final (index, ingredient) in meal.ingredients.indexed) {
              b.insert(
                _db.plannedMealIngredients,
                RawValuesInsertable<PlannedMealIngredientRow>(ingredientColumns(
                  ingredient,
                  index,
                  parentColumn: 'planned_meal_id',
                  parentId: meal.id,
                )),
              );
            }
          }
        }),
      );

  @override
  Future<void> deletePlannedMeal(String id) => guardStorage(() async {
        final now = DateTime.now().toUtc();
        await (_db.update(_db.plannedMeals)..where((t) => t.id.equals(id)))
            .write(PlannedMealsCompanion(deletedAt: Value(now), updatedAt: Value(now)));
      });

  @override
  Stream<List<ShoppingItem>> watchShoppingState(DateTime weekStart) =>
      (_db.select(_db.shoppingStates)
            ..where((t) => t.weekStart.equals(weekStart.dayKey))
            ..orderBy([(t) => OrderingTerm(expression: t.name)]))
          .watch()
          .map((rows) => [
                for (final r in rows)
                  ShoppingItem(
                    key: r.itemKey,
                    name: r.name,
                    isChecked: r.isChecked,
                    isCustom: r.isCustom,
                  ),
              ]);

  @override
  Future<void> saveShoppingItem(DateTime weekStart, ShoppingItem item) => guardStorage(
        () => _db.into(_db.shoppingStates).insertOnConflictUpdate(
              ShoppingStateRow(
                weekStart: weekStart.dayKey,
                itemKey: item.key,
                name: item.name,
                isChecked: item.isChecked,
                isCustom: item.isCustom,
                updatedAt: DateTime.now().toUtc(),
              ),
            ),
      );

  @override
  Future<void> deleteShoppingItem(DateTime weekStart, String key) => guardStorage(
        () => (_db.delete(_db.shoppingStates)
              ..where((t) => t.weekStart.equals(weekStart.dayKey) & t.itemKey.equals(key)))
            .go(),
      );

  PlannedMealRow _toRow(PlannedMeal m) => PlannedMealRow(
        id: m.id,
        day: m.day.dayKey,
        category: m.category.name,
        name: m.name,
        recipeId: m.recipeId,
        servings: m.servings,
        notes: m.notes,
        consumedMealId: m.consumedMealId,
        isDemo: m.isDemo,
        createdAt: m.createdAt.toUtc(),
        updatedAt: m.updatedAt.toUtc(),
      );
}
