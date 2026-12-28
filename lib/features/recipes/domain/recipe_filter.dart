import '../../../core/utils/text_search.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/ingredient.dart';
import '../../../shared/models/nutrition.dart';
import 'recipe.dart';

enum RecipeScope { all, favourites, own }

class RecipeFilter {
  const RecipeFilter({
    this.query = '',
    this.scope = RecipeScope.all,
    this.category,
    this.maxKcal,
    this.minProtein,
    this.maxFat,
    this.maxMinutes,
    this.without = const {},
    this.withoutAllergens = const {},
  });

  final String query;
  final RecipeScope scope;
  final RecipeCategory? category;

  /// Limits per serving. Recipes with an unknown value never pass them.
  final double? maxKcal;
  final double? minProtein;
  final double? maxFat;
  final int? maxMinutes;
  final Set<FoodTrait> without;
  final Set<Allergen> withoutAllergens;

  /// Number of limits set in the filter sheet.
  int get activeLimits =>
      [maxKcal, minProtein, maxFat, maxMinutes].nonNulls.length +
      without.length +
      withoutAllergens.length;

  bool matches(Recipe r) {
    if (category != null && r.category != category) return false;
    switch (scope) {
      case RecipeScope.favourites when !r.userData.isFavorite:
      case RecipeScope.own when !r.isCustom:
        return false;
      default:
    }
    if (!matchesQuery(query, [r.title, for (final i in r.ingredients) i.name])) return false;
    if (maxMinutes != null && (r.preparationMinutes ?? 1 << 30) > maxMinutes!) return false;
    if (without.isNotEmpty &&
        (!r.ingredients.traitsKnown || r.ingredients.traits.intersection(without).isNotEmpty)) {
      return false;
    }
    if (r.ingredients.allergens.intersection(withoutAllergens).isNotEmpty) return false;
    if (withoutAllergens.isNotEmpty && r.ingredients.any((i) => i.foodId == null)) return false;

    if (maxKcal == null && minProtein == null && maxFat == null) return true;
    final n = r.nutritionPerServing;
    bool atMost(Nutrient nutrient, double? limit) =>
        limit == null ||
        (!n.isPartial(nutrient) && (n[nutrient] ?? double.infinity) <= limit);
    return atMost(Nutrient.kcal, maxKcal) &&
        atMost(Nutrient.fat, maxFat) &&
        (minProtein == null || (n[Nutrient.protein] ?? 0) >= minProtein!);
  }

  RecipeFilter copyWith({
    String? query,
    RecipeScope? scope,
    RecipeCategory? Function()? category,
    double? Function()? maxKcal,
    double? Function()? minProtein,
    double? Function()? maxFat,
    int? Function()? maxMinutes,
    Set<FoodTrait>? without,
    Set<Allergen>? withoutAllergens,
  }) =>
      RecipeFilter(
        query: query ?? this.query,
        scope: scope ?? this.scope,
        category: category == null ? this.category : category(),
        maxKcal: maxKcal == null ? this.maxKcal : maxKcal(),
        minProtein: minProtein == null ? this.minProtein : minProtein(),
        maxFat: maxFat == null ? this.maxFat : maxFat(),
        maxMinutes: maxMinutes == null ? this.maxMinutes : maxMinutes(),
        without: without ?? this.without,
        withoutAllergens: withoutAllergens ?? this.withoutAllergens,
      );
}
