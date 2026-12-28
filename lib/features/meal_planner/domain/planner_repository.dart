import 'planned_meal.dart';
import 'shopping_list.dart';

abstract class PlannerRepository {
  Stream<List<PlannedMeal>> watchPlannedMeals();
  Future<List<PlannedMeal>> getPlannedMeals();
  Future<void> savePlannedMeal(PlannedMeal meal);
  Future<void> savePlannedMeals(List<PlannedMeal> meals);
  Future<void> deletePlannedMeal(String id);

  /// Ticks and manually added items; computed items are not stored.
  Stream<List<ShoppingItem>> watchShoppingState(DateTime weekStart);
  Future<void> saveShoppingItem(DateTime weekStart, ShoppingItem item);
  Future<void> deleteShoppingItem(DateTime weekStart, String key);
}
