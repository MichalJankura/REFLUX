import 'dart:math';

import '../../core/extensions/date_time_x.dart';
import '../../core/utils/ids.dart';
import '../../features/food_database/domain/food.dart';
import '../../features/food_database/domain/ingredient_calculator.dart';
import '../../features/food_diary/domain/meal.dart';
import '../../features/food_diary/domain/meal_factory.dart';
import '../../features/meal_planner/domain/planned_meal.dart';
import '../../features/recipes/domain/recipe.dart';
import '../../features/symptoms/domain/symptom.dart';
import '../../shared/models/food_enums.dart';
import '../../shared/models/ingredient.dart';
import '../../shared/models/nutrition.dart';
import 'seed_loader.dart';

class DemoData {
  const DemoData({required this.meals, required this.symptoms, required this.plan});

  final List<Meal> meals;
  final List<SymptomEntry> symptoms;
  final List<PlannedMeal> plan;
}

/// Simulates several weeks of a diary, flagged `isDemo` throughout.
///
/// Symptoms are drawn at random with a higher chance after meals that are
/// fatty, spicy, or contain onion, chocolate or coffee, so the charts show a
/// pattern. The numbers model nothing medical.
class DemoDataGenerator {
  DemoDataGenerator({required this.foods, required this.recipes, DateTime? now, int seed = 7})
      : _now = now ?? DateTime.now(),
        _random = Random(seed);

  final List<Food> foods;
  final List<Recipe> recipes;
  final DateTime _now;
  final Random _random;

  static const historyDays = 63;

  late final _foodById = {for (final f in foods) f.id: f};

  DemoData generate() {
    final meals = <Meal>[];
    final symptoms = <SymptomEntry>[];
    for (var offset = historyDays; offset >= 0; offset--) {
      // A real diary has gaps.
      if (offset > 1 && _random.nextDouble() < 0.05) continue;
      final day = _now.startOfDay.addDays(-offset);
      final stress = 1 + _random.nextInt(5);
      final sleep = 2 + _random.nextInt(4);
      for (final meal in _mealsFor(day)) {
        if (meal.consumedAt.isAfter(_now)) continue;
        meals.add(meal);
        symptoms.addAll(_symptomsAfter(meal, offset, stress, sleep));
      }
    }
    return DemoData(meals: meals, symptoms: symptoms, plan: _weekPlan());
  }

  T _pick<T>(List<T> items) => items[_random.nextInt(items.length)];

  List<Recipe> _byCategory(Set<RecipeCategory> categories) =>
      recipes.where((r) => categories.contains(r.category)).toList();

  DateTime _at(DateTime day, int hour) =>
      DateTime(day.year, day.month, day.day, hour, _random.nextInt(12) * 5);

  Iterable<Meal> _mealsFor(DateTime day) sync* {
    yield _fromRecipe(
      _pick(_byCategory({RecipeCategory.breakfast})),
      _at(day, 7),
      MealCategory.breakfast,
      drink: _random.nextDouble() < 0.6 ? 'kava_mlieko' : 'caj_harmancek',
    );
    if (_random.nextDouble() < 0.45) {
      yield _simple(
        _pick(const ['banan', 'jablko', 'jogurt_biely', 'cokolada_mliecna', 'hruska']),
        _at(day, 10),
        MealCategory.morningSnack,
      );
    }
    yield _fromRecipe(
      _pick(_byCategory({RecipeCategory.main, RecipeCategory.soup})),
      _at(day, 12),
      MealCategory.lunch,
    );
    if (_random.nextDouble() < 0.5) {
      yield _fromRecipe(
        _pick(_byCategory({RecipeCategory.snack, RecipeCategory.dessert})),
        _at(day, 15),
        MealCategory.afternoonSnack,
      );
    }
    yield _fromRecipe(
      _pick(_byCategory({RecipeCategory.main, RecipeCategory.side, RecipeCategory.soup})),
      _at(day, 18 + _random.nextInt(3)),
      MealCategory.dinner,
    );
  }

  Meal _fromRecipe(Recipe recipe, DateTime at, MealCategory category, {String? drink}) {
    final meal = MealFactory.fromRecipe(recipe, at: at, category: category);
    return meal.copyWith(
      isDemo: true,
      ingredients: [
        ...meal.ingredients,
        if (drink != null) ?_ingredient(drink, 200, MeasureUnit.milliliter),
      ],
      createdAt: at,
      updatedAt: at,
    );
  }

  Meal _simple(String foodKey, DateTime at, MealCategory category) {
    final food = _foodById[seedFoodId(foodKey)];
    final blank = MealFactory.blank(at: at, category: category);
    return blank.copyWith(
      name: food?.name ?? foodKey,
      ingredients: [?_ingredient(foodKey, 120, MeasureUnit.gram)],
      isDemo: true,
      createdAt: at,
      updatedAt: at,
    );
  }

  Ingredient? _ingredient(String key, double amount, MeasureUnit unit) {
    final food = _foodById[seedFoodId(key)];
    return food == null ? null : IngredientCalculator.fromFood(food, amount, unit);
  }

  Iterable<SymptomEntry> _symptomsAfter(Meal meal, int daysAgo, int stress, int sleep) sync* {
    final traits = meal.ingredients.traits;
    final fat = meal.nutritionalValues[Nutrient.fat] ?? 0;
    var chance = 0.05 + (stress - 3) * 0.02;
    if (fat > 25) chance += 0.28;
    if (traits.contains(FoodTrait.onion)) chance += 0.22;
    if (traits.contains(FoodTrait.spicy)) chance += 0.2;
    if (traits.contains(FoodTrait.chocolate)) chance += 0.25;
    if (traits.contains(FoodTrait.caffeine)) chance += 0.06;
    if (meal.consumedAt.hour >= 20) chance += 0.12;
    // Slight improvement over time gives the trend charts something to show.
    chance *= 0.75 + 0.45 * daysAgo / historyDays;
    if (_random.nextDouble() > chance) return;

    final start = meal.consumedAt.add(Duration(minutes: 25 + _random.nextInt(36) * 5));
    if (start.isAfter(_now)) return;
    final keys = [
      _pick(const ['heartburn', 'heartburn', 'heartburn', 'acid_reflux', 'acid_reflux',
        'fullness', 'bloating', 'burping', 'regurgitation', 'throat', 'stomach_pain']),
      if (_random.nextDouble() < 0.25) _pick(const ['bloating', 'burping', 'nausea', 'cough']),
    ];
    final withMedication = _random.nextDouble() < 0.2;
    for (final key in keys.toSet()) {
      yield SymptomEntry(
        id: newId(),
        typeId: seedSymptomTypeId(key),
        typeName: SeedLoader.symptomNames[key]!,
        intensity: (2 + _random.nextInt(4) + chance * 4 + (daysAgo > 35 ? 1 : 0))
            .round()
            .clamp(1, 9),
        startedAt: start,
        duration: Duration(minutes: 15 + _random.nextInt(12) * 10),
        medication: withMedication ? 'Antacidum (ukážka)' : '',
        reliefAfterMedication: withMedication ? _pick(MedicationRelief.values) : null,
        context: SymptomContext(
          stress: stress,
          sleepQuality: sleep,
          position: _pick(BodyPosition.values),
          lastMealAt: meal.consumedAt,
        ),
        isDemo: true,
        createdAt: start,
        updatedAt: start,
      );
    }
  }

  List<PlannedMeal> _weekPlan() {
    final monday = _now.startOfWeek;
    final calm = recipes
        .where((r) => r.ingredients.traits.isEmpty)
        .toList();
    final slots = {
      MealCategory.breakfast: {RecipeCategory.breakfast},
      MealCategory.lunch: {RecipeCategory.main},
      MealCategory.afternoonSnack: {RecipeCategory.snack},
      MealCategory.dinner: {RecipeCategory.soup, RecipeCategory.side},
    };
    return [
      for (var d = 0; d < 7; d++)
        for (final MapEntry(key: slot, value: categories) in slots.entries)
          if (slot != MealCategory.afternoonSnack || d.isEven)
            _planned(
              _pick(calm.where((r) => categories.contains(r.category)).toList()),
              monday.addDays(d),
              slot,
            ),
    ];
  }

  PlannedMeal _planned(Recipe recipe, DateTime day, MealCategory slot) => PlannedMeal(
        id: newId(),
        day: day,
        category: slot,
        name: recipe.title,
        recipeId: recipe.id,
        ingredients: MealFactory.withNewIds(recipe.ingredientsPerServing),
        isDemo: true,
        createdAt: _now,
        updatedAt: _now,
      );
}
