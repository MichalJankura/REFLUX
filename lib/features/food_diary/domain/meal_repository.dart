import 'meal.dart';

abstract class MealRepository {
  /// Newest first.
  Stream<List<Meal>> watchMeals();
  Future<List<Meal>> getMeals();
  Future<Meal?> getMealById(String id);
  Future<void> saveMeal(Meal meal);
  Future<void> saveMeals(List<Meal> meals);
  Future<void> deleteMeal(String id);
}
