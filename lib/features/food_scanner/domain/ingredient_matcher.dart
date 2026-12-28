import '../../../core/utils/text_search.dart';
import '../../../shared/models/ingredient.dart';
import '../../food_database/domain/food.dart';
import '../../food_database/domain/ingredient_calculator.dart';
import 'food_image_analyzer.dart';

/// Links recognised names to the food database.
abstract final class IngredientMatcher {
  /// Exact name or alternative name first, then a food containing all words.
  static Food? match(String name, List<Food> foods) {
    final wanted = normalizeText(name);
    if (wanted.isEmpty) return null;
    for (final f in foods) {
      if (normalizeText(f.name) == wanted || f.altNames.any((a) => normalizeText(a) == wanted)) {
        return f;
      }
    }
    final partial = foods.where((f) => matchesQuery(name, [f.name, ...f.altNames])).toList()
      ..sort((a, b) => a.name.length.compareTo(b.name.length));
    return partial.firstOrNull;
  }

  static Ingredient toIngredient(DetectedIngredient detected, List<Food> foods) {
    final food = match(detected.name, foods);
    return food == null
        ? IngredientCalculator.unknown(detected.name, detected.estimatedAmount, detected.unit)
        : IngredientCalculator.fromFood(food, detected.estimatedAmount, detected.unit);
  }
}
