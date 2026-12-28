import '../../recipes/domain/recipe.dart';

enum RecommendationKind { needsData, observation, recipe, alternative }

class Recommendation {
  const Recommendation({
    required this.key,
    required this.kind,
    required this.title,
    required this.body,
    required this.reasons,
    this.recipe,
    this.relatedRecipes = const [],
  });

  /// Stable, so a hidden recommendation stays hidden.
  final String key;
  final RecommendationKind kind;
  final String title;
  final String body;

  /// Why it was generated; never empty.
  final List<String> reasons;
  final Recipe? recipe;
  final List<Recipe> relatedRecipes;
}

/// Recipe ranked for this user, with the reasons that moved it.
class RankedRecipe {
  const RankedRecipe(this.recipe, this.score, this.reasons);

  final Recipe recipe;
  final double score;
  final List<String> reasons;
}
