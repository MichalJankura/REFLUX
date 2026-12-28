import '../../../core/extensions/date_time_x.dart';
import '../../../core/utils/ids.dart';
import '../../food_diary/domain/meal.dart';
import '../../food_diary/domain/meal_factory.dart';
import '../../food_diary/domain/meal_repository.dart';
import 'planned_meal.dart';
import 'planner_repository.dart';

/// Records a planned meal as eaten: creates a diary entry and links it.
class ConsumePlannedMeal {
  const ConsumePlannedMeal(this._planner, this._meals);

  final PlannerRepository _planner;
  final MealRepository _meals;

  Future<Meal> call(PlannedMeal planned, {DateTime? consumedAt}) async {
    if (planned.consumedMealId case final id?) {
      final existing = await _meals.getMealById(id);
      if (existing != null) return existing;
    }
    final now = DateTime.now();
    final meal = Meal(
      id: newId(),
      name: planned.name,
      consumedAt: consumedAt ?? defaultTime(planned, now),
      category: planned.category,
      ingredients: MealFactory.withNewIds(planned.ingredients),
      notes: planned.notes,
      recipeId: planned.recipeId,
      source: MealSource.planner,
      isDemo: planned.isDemo,
      createdAt: now,
      updatedAt: now,
    );
    await _meals.saveMeal(meal);
    await _planner.savePlannedMeal(
      planned.copyWith(consumedMealId: () => meal.id, updatedAt: now),
    );
    return meal;
  }

  /// Now for today's plan, otherwise the usual hour of that slot.
  static DateTime defaultTime(PlannedMeal planned, DateTime now) =>
      planned.day.isSameDay(now)
          ? now
          : DateTime(planned.day.year, planned.day.month, planned.day.day,
              planned.category.defaultHour);
}
