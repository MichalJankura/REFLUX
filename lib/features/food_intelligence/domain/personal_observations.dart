import '../../../shared/models/ingredient.dart';
import '../../analytics/domain/analytics_engine.dart';
import '../../analytics/domain/analytics_models.dart';
import '../../analytics/domain/meal_factor.dart';
import '../../food_diary/domain/meal.dart';

/// What the user's own diary says about foods and properties of a new meal.
///
/// Only co-occurrence, always next to the meals without the same property.
/// With few records the list is empty: silence is better than a guess.
abstract final class PersonalObservations {
  /// Below this a pattern could be a coincidence of two evenings.
  static const minimumFollowed = 3;
  static const maximumShown = 3;

  static List<Association> find(
    AnalyticsEngine engine,
    List<Ingredient> ingredients, {
    String dishName = '',
    DateTime? now,
  }) {
    final dish = _normalized(dishName);
    final factors = {
      if (dish.isNotEmpty)
        'dish': MealFactor(
          key: 'dish:$dish',
          label: dishName.trim(),
          phrase: '„${dishName.trim()}“',
          matches: (Meal m) => _normalized(m.name) == dish,
        ),
      for (final i in ingredients)
        if (i.foodId case final id?) 'food:$id': MealFactor.forFood(id, i.name),
      for (final t in ingredients.traits) 'trait:${t.name}': MealFactor.forTrait(t),
    };
    final filter = AnalyticsFilter(
      range: DateRange(DateTime(2000), (now ?? DateTime.now()).add(const Duration(days: 1))),
    );
    return [for (final f in factors.values) engine.association(f, filter)]
        .where((a) =>
            a.evidence != EvidenceLevel.insufficient &&
            a.withFactorFollowed >= minimumFollowed)
        .toList()
      ..sort((a, b) => b.difference.compareTo(a.difference));
  }

  static String _normalized(String text) => text.trim().toLowerCase();
}
