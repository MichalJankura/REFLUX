import '../../../core/extensions/date_time_x.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/ingredient.dart';
import '../../../shared/models/nutrition.dart';
import '../../analytics/domain/analytics_engine.dart';
import '../../analytics/domain/analytics_models.dart';
import '../../analytics/domain/meal_factor.dart';
import '../../food_database/domain/food.dart';
import '../../food_diary/domain/meal.dart';
import '../../food_intelligence/domain/food_assessment.dart';
import '../../profile/domain/user_profile.dart';
import '../../recipes/domain/recipe.dart';
import '../../symptoms/domain/symptom.dart';
import 'ingredient_alternatives.dart';
import 'recommendation.dart';

/// Transparent rule-based recommendations.
///
/// Every output lists the records or settings it is based on. It never
/// diagnoses, never comments on medication and never calls a food forbidden.
class RecommendationEngine {
  RecommendationEngine({
    required this.meals,
    required this.symptoms,
    required this.recipes,
    required this.foods,
    required this.profile,
    required Duration window,
    DateTime? now,
  })  : now = now ?? DateTime.now(),
        _analytics = AnalyticsEngine(meals: meals, symptoms: symptoms, window: window);

  final List<Meal> meals;
  final List<SymptomEntry> symptoms;
  final List<Recipe> recipes;
  final List<Food> foods;
  final UserProfile? profile;
  final DateTime now;
  final AnalyticsEngine _analytics;

  static const historyDays = 42;
  static const minMeals = 15;
  static const minSymptoms = 5;

  /// How much more often symptoms must follow before it is worth a mention.
  static const minDifference = 0.15;

  late final AnalyticsFilter _filter = AnalyticsFilter(
    range: DateRange(now.startOfDay.addDays(-historyDays), now.startOfDay.addDays(1)),
  );

  late final PeriodStats _stats = _analytics.stats(_filter);

  bool get hasEnoughData =>
      _stats.mealCount >= minMeals && _stats.symptomCount >= minSymptoms;

  /// Repeated observations strong enough to mention, strongest first.
  late final List<Association> observations = !hasEnoughData
      ? const []
      : [
          for (final a in _analytics.factorAssociations(_filter))
            if (a.evidence != EvidenceLevel.insufficient &&
                a.withFactorFollowed >= 3 &&
                a.difference >= minDifference)
              a,
        ];

  List<Recommendation> build() => [
        if (!hasEnoughData) _needsData(),
        for (final a in observations.take(3)) _observation(a),
        ..._alternatives().take(4),
        for (final r in rankRecipes().take(6)) _recipe(r),
      ];

  Recommendation _needsData() => Recommendation(
        key: 'needs-data',
        kind: RecommendationKind.needsData,
        title: tr('Zatiaľ je málo záznamov'),
        body: tr('Osobné súvislosti sa zobrazia po aspoň {m} jedlách a {s} symptómoch '
            'za posledných {d} dní. Dovtedy vychádzajú tipy iba z tvojho profilu.', {
          'm': minMeals,
          's': minSymptoms,
          'd': historyDays,
        }),
        reasons: [
          tr('Zaznamenané jedlá: {n} z {m}', {'n': _stats.mealCount, 'm': minMeals}),
          tr('Zaznamenané symptómy: {n} z {m}', {'n': _stats.symptomCount, 'm': minSymptoms}),
        ],
      );

  Recommendation _observation(Association a) => Recommendation(
        key: 'observation:${a.factor.key}',
        kind: RecommendationKind.observation,
        title: a.factor.label,
        body: tr('V posledných týždňoch sa ťažkosti objavovali častejšie po jedlách {p}. '
            'Môžeš vyskúšať jedlá bez tejto vlastnosti a sledovať, či sa niečo zmení.',
            {'p': a.factor.phrase}),
        reasons: [
          tr('Ťažkosti nasledovali po {a} z {b} takýchto jedál ({p}).', {
            'a': a.withFactorFollowed,
            'b': a.withFactor,
            'p': Fmt.percent(a.rate),
          }),
          tr('Pri ostatných jedlách to bolo {a} z {b} ({p}).', {
            'a': a.othersFollowed,
            'b': a.others,
            'p': Fmt.percent(a.otherRate),
          }),
          tr('Obdobie: posledných {d} dní, do {h} h po jedle.', {
            'd': historyDays,
            'h': _analytics.window.inHours,
          }),
          tr('Kvalita údajov: {e}. Ide o súvis v čase, nie o dôkaz príčiny.',
              {'e': a.evidence.label.toLowerCase()}),
        ],
        relatedRecipes: [
          for (final r in rankRecipes())
            if (!_recipeHasFactor(r.recipe, a.factor)) r.recipe,
        ].take(3).toList(),
      );

  bool _recipeHasFactor(Recipe recipe, MealFactor factor) {
    if (factor.trait case final trait?) {
      // An unknown composition cannot be presented as free of the trait.
      return recipe.ingredients.traits.contains(trait) || !recipe.ingredients.traitsKnown;
    }
    final n = recipe.nutritionPerServing;
    return switch (factor.key) {
      // Unknown fat must not be presented as low fat.
      'fat' => n.isPartial(Nutrient.fat) ||
          (n[Nutrient.fat] ?? double.infinity) >= RefluxThresholds.mealFatG,
      'portion' =>
        recipe.ingredientsPerServing.totalBaseAmount >= RefluxThresholds.mealPortionG,
      _ => false,
    };
  }

  /// Swaps for foods the user really eats and that relate to her own data.
  Iterable<Recommendation> _alternatives() sync* {
    final byId = {for (final f in foods) f.id: f};
    final observed = {for (final a in observations) a.factor.key: a};
    final ownTraits = {for (final t in profile?.triggerTraits ?? <FoodTrait>{}) 'trait:${t.name}'};
    final recent = _analytics.meals(_filter);

    for (final alt in ingredientAlternatives) {
      final from = byId[alt.fromId];
      if (from == null) continue;
      final isTriggerFood = profile?.triggerFoodIds.contains(alt.fromId) ?? false;
      final observation = observed[alt.removes];
      if (observation == null && !ownTraits.contains(alt.removes) && !isTriggerFood) continue;
      final uses =
          recent.where((m) => m.ingredients.any((i) => i.foodId == alt.fromId)).length;
      if (uses < 2 && !isTriggerFood) continue;
      final options = [
        for (final id in alt.toIds)
          if (byId[id] case final food? when isAllowed(food.allergens, {food.id}, food.traits)) food,
      ];
      if (options.isEmpty) continue;
      yield Recommendation(
        key: 'alternative:${alt.fromKey}',
        kind: RecommendationKind.alternative,
        title: tr('Namiesto „{f}“', {'f': from.name}),
        body: '${options.map((f) => f.name).join(', ')}. ${tr(alt.reason)}',
        reasons: [
          if (uses > 0)
            tr('Za posledných {d} dní si to jedla {n}×.', {'d': historyDays, 'n': uses}),
          if (observation != null)
            tr('V tvojich záznamoch je opakovaný súvis: {l}.',
                {'l': observation.factor.label.toLowerCase()}),
          if (ownTraits.contains(alt.removes) || isTriggerFood)
            tr('V profile to máš medzi známymi spúšťačmi.'),
        ],
      );
    }
  }

  /// Hard limits: allergies and self-reported triggers.
  bool isAllowed(Set<Allergen> allergens, Set<String> foodIds, Set<FoodTrait> traits) {
    final p = profile;
    if (p == null) return true;
    return p.allergens.intersection(allergens).isEmpty &&
        p.triggerFoodIds.intersection(foodIds).isEmpty &&
        p.triggerTraits.intersection(traits).isEmpty;
  }

  /// With allergies, triggers or a diet set, recipes of unknown composition
  /// are not suggested at all.
  bool get _hasRestrictions {
    final p = profile;
    return p != null &&
        (p.allergens.isNotEmpty ||
            p.triggerFoodIds.isNotEmpty ||
            p.triggerTraits.isNotEmpty ||
            p.dietaryPreferences.isNotEmpty);
  }

  static const _animalCategories = {FoodCategory.meat, FoodCategory.fish};

  bool _fitsDiet(Recipe recipe, Map<String, Food> byId) {
    final diet = profile?.dietaryPreferences ?? const <String>{};
    if (diet.isEmpty) return true;
    final allergens = recipe.ingredients.allergens;
    final items = [for (final i in recipe.ingredients) ?byId[i.foodId]];
    final vegan = diet.contains('Vegánska strava');
    if (vegan || diet.contains('Vegetariánska strava')) {
      if (items.any((f) => _animalCategories.contains(f.category) || f.id == _chickenBrothId)) {
        return false;
      }
    }
    if (vegan &&
        (allergens.contains(Allergen.milk) ||
            allergens.contains(Allergen.eggs) ||
            items.any((f) => f.id == _honeyId))) {
      return false;
    }
    if (diet.contains('Bez lepku') && allergens.contains(Allergen.gluten)) return false;
    if (diet.contains('Bez laktózy') && allergens.contains(Allergen.milk)) return false;
    return true;
  }

  static final _chickenBrothId = _seed('vyvar_kuraci');
  static final _honeyId = _seed('med');
  static String _seed(String key) => IngredientAlternative(key, const [], '', '').fromId;

  List<RankedRecipe>? _ranked;

  /// Recipes the user can eat, best match first.
  List<RankedRecipe> rankRecipes({RecipeCategory? category}) {
    final all = _ranked ??= _rank();
    return category == null
        ? all
        : all.where((r) => r.recipe.category == category).toList();
  }

  List<RankedRecipe> _rank() {
    final byId = {for (final f in foods) f.id: f};
    final since = now.subtract(const Duration(days: 4));
    final recentNames = {
      for (final m in meals)
        if (m.consumedAt.isAfter(since)) m.name,
    };
    final preferred = profile?.preferredFoodIds ?? const <String>{};
    final lessFat = profile?.dietaryPreferences.contains('Menej tuku') ?? false;

    final ranked = <RankedRecipe>[];
    for (final recipe in recipes) {
      final foodIds = {for (final i in recipe.ingredients) ?i.foodId};
      if (!isAllowed(recipe.ingredients.allergens, foodIds, recipe.ingredients.traits)) continue;
      if (!_fitsDiet(recipe, byId)) continue;
      if (_hasRestrictions && !recipe.ingredients.traitsKnown) continue;
      final own = recipe.userData;
      if (own.rating != null && own.rating! <= 2) continue;

      var score = 0.0;
      final reasons = <String>[];
      final present = FoodPropertyEvaluator.evaluate(
        recipe.ingredientsPerServing,
        preparation: recipe.preparationMethod,
        profile: profile,
      ).present;
      score -= present.length * 1.5;
      if (present.isEmpty) {
        reasons.add(tr('Obsahuje málo sledovaných vlastností.'));
      }

      final avoided = <String>[];
      for (final o in observations) {
        if (_recipeHasFactor(recipe, o.factor)) {
          score -= 4 * o.difference + 1;
        } else if (o.factor.key != MealFactor.lateMeal.key) {
          avoided.add(o.factor.label.toLowerCase());
        }
      }
      if (avoided.isNotEmpty) {
        score += avoided.length * 0.5;
        reasons.add(tr('Nemá vlastnosti, po ktorých si častejšie zaznamenala ťažkosti: {l}.',
            {'l': avoided.take(3).join(', ')}));
      }
      if (own.isFavorite) {
        score += 2;
        reasons.add(tr('Máš ho medzi obľúbenými.'));
      }
      if (own.isLiked) score += 1;
      if (own.rating case final rating? when rating >= 4) {
        score += rating - 2;
        reasons.add(tr('Ohodnotila si ho na {n} z 5.', {'n': rating}));
      }
      final liked = [
        for (final i in recipe.ingredients)
          if (preferred.contains(i.foodId)) i.name,
      ];
      if (liked.isNotEmpty) {
        score += liked.length;
        reasons.add(tr('Obsahuje tvoje preferované potraviny: {l}.', {'l': liked.join(', ')}));
      }
      if (lessFat) {
        final fat = recipe.nutritionPerServing[Nutrient.fat];
        if (fat != null && fat < 12) {
          score += 1;
          reasons.add(tr('Má menej tuku ({v} g na porciu).', {'v': Fmt.number(fat)}));
        }
      }
      if (recentNames.contains(recipe.title)) score -= 3;
      if (reasons.isEmpty) {
        reasons.add(tr('Neobsahuje alergény ani spúšťače z tvojho profilu.'));
      }
      // Rotates equally good recipes from day to day, stable within a day.
      final variety = (recipe.id.hashCode ^ now.dayKey.hashCode).abs() % 100 / 100;
      ranked.add(RankedRecipe(recipe, score + variety, reasons));
    }
    return ranked..sort((a, b) => b.score.compareTo(a.score));
  }

  Recommendation _recipe(RankedRecipe r) => Recommendation(
        key: 'recipe:${r.recipe.id}',
        kind: RecommendationKind.recipe,
        title: r.recipe.title,
        body: r.recipe.description,
        reasons: r.reasons,
        recipe: r.recipe,
      );
}
