import 'package:flutter_test/flutter_test.dart';
import 'package:reflux_diary/core/extensions/date_time_x.dart';
import 'package:reflux_diary/features/food_intelligence/domain/food_assessment.dart';
import 'package:reflux_diary/features/meal_planner/domain/shopping_list.dart';
import 'package:reflux_diary/features/profile/domain/user_profile.dart';
import 'package:reflux_diary/features/recipes/domain/recipe.dart';
import 'package:reflux_diary/features/recipes/domain/recipe_filter.dart';
import 'package:reflux_diary/features/recommendations/domain/recommendation.dart';
import 'package:reflux_diary/features/recommendations/domain/recommendation_engine.dart';
import 'package:reflux_diary/features/settings/domain/app_settings.dart';
import 'package:reflux_diary/features/settings/domain/reminder_planner.dart';
import 'package:reflux_diary/shared/models/food_enums.dart';
import 'package:reflux_diary/shared/models/nutrition.dart';

import '../support/builders.dart';

UserProfile profile({
  Set<Allergen> allergens = const {},
  Set<FoodTrait> traits = const {},
  Set<String> diet = const {},
}) =>
    UserProfile(
      id: 'me',
      allergens: allergens,
      triggerTraits: traits,
      dietaryPreferences: diet,
      createdAt: created,
      updatedAt: created,
    );

void main() {
  final now = DateTime(2026, 5, 20, 12);

  group('food assessment', () {
    test('names the source of every finding', () {
      final a = FoodPropertyEvaluator.evaluate([
        ingredient('Paradajka', traits: {FoodTrait.acidic}),
      ]);
      final acidic = a.findings.firstWhere((f) => f.key == FoodTrait.acidic.name);
      expect(acidic.status, FindingStatus.present);
      expect(acidic.explanation, contains('Paradajka'));
      expect(a.level, AssessmentLevel.low);
    });

    test('unknown composition is never presented as fine', () {
      final a = FoodPropertyEvaluator.evaluate([
        ingredient('Neznáme', traitsKnown: false, values: Nutrition.unknown),
      ]);
      expect(a.level, AssessmentLevel.incomplete);
      // Only the amount is known, so only the portion can be judged.
      expect(
        [for (final f in a.findings) if (f.status == FindingStatus.absent) f.key],
        ['portion'],
      );
    });

    test('own trigger comes first', () {
      final a = FoodPropertyEvaluator.evaluate(
        [ingredient('Káva', traits: {FoodTrait.caffeine})],
        profile: profile(traits: {FoodTrait.caffeine}),
      );
      expect(a.level, AssessmentLevel.personalTrigger);
    });
  });

  group('recommendations', () {
    RecommendationEngine engine({
      List meals = const [],
      List symptoms = const [],
      List<Recipe> recipes = const [],
      UserProfile? user,
    }) =>
        RecommendationEngine(
          meals: meals.cast(),
          symptoms: symptoms.cast(),
          recipes: recipes,
          foods: const [],
          profile: user,
          window: const Duration(hours: 4),
          now: now,
        );

    test('says so when there is too little data', () {
      final result = engine().build();
      expect(result.first.kind, RecommendationKind.needsData);
      expect(result.where((r) => r.kind == RecommendationKind.observation), isEmpty);
    });

    test('mentions a repeated pattern with its numbers', () {
      final spicy = ingredient('Chilli', traits: {FoodTrait.spicy});
      final e = engine(
        meals: [
          for (var i = 1; i <= 10; i++) ...[
            meal(now.addDays(-i), ingredients: [spicy]),
            meal(now.addDays(-i).add(const Duration(hours: 6))),
          ],
        ],
        symptoms: [
          for (var i = 1; i <= 7; i++) symptom(now.addDays(-i).add(const Duration(hours: 1))),
        ],
      );
      final o = e.build().firstWhere((r) => r.kind == RecommendationKind.observation);
      expect(o.title, FoodTrait.spicy.label);
      expect(o.reasons.first, contains('7 z 10'));
      expect(o.reasons.join(), contains('nie o dôkaz príčiny'));
    });

    test('never suggests allergens, triggers or unknown composition', () {
      final recipes = [
        recipe('S mliekom', ingredients: [ingredient('Mlieko', allergens: {Allergen.milk})]),
        recipe('Pikantné', ingredients: [ingredient('Chilli', traits: {FoodTrait.spicy})]),
        recipe('Neznáme', ingredients: [ingredient('?', traitsKnown: false)]),
        recipe('Ryža'),
      ];
      final e = engine(
        recipes: recipes,
        user: profile(allergens: {Allergen.milk}, traits: {FoodTrait.spicy}),
      );
      expect([for (final r in e.rankRecipes()) r.recipe.title], ['Ryža']);
    });

    test('every recommendation gives a reason', () {
      for (final r in engine(recipes: [recipe('Ryža')]).build()) {
        expect(r.reasons, isNotEmpty, reason: r.title);
      }
    });

    test('low rated recipes disappear, favourites move up', () {
      final e = engine(recipes: [
        recipe('Zlý', userData: const RecipeUserData(rating: 1)),
        recipe('Bežný'),
        recipe('Obľúbený', userData: const RecipeUserData(isFavorite: true)),
      ]);
      expect([for (final r in e.rankRecipes()) r.recipe.title], ['Obľúbený', 'Bežný']);
    });
  });

  group('recipe filter', () {
    test('search ignores accents and looks into ingredients', () {
      final r = recipe('Kaša', ingredients: [ingredient('Jablko červené')]);
      expect(const RecipeFilter(query: 'kasa').matches(r), isTrue);
      expect(const RecipeFilter(query: 'cervene').matches(r), isTrue);
      expect(const RecipeFilter(query: 'losos').matches(r), isFalse);
    });

    test('unknown values do not pass a limit', () {
      final r = recipe('Neznáme', ingredients: [ingredient('?', values: Nutrition.unknown)]);
      expect(const RecipeFilter(maxKcal: 500).matches(r), isFalse);
      expect(const RecipeFilter(maxFat: 500).matches(r), isFalse);
      expect(const RecipeFilter().matches(r), isTrue);
    });

    test('limits, traits and time', () {
      final r = recipe('Curry', minutes: 40, ingredients: [
        ingredient('Chilli', traits: {FoodTrait.spicy}, values: nutrition(kcal: 450)),
      ]);
      expect(const RecipeFilter(maxKcal: 400).matches(r), isFalse);
      expect(const RecipeFilter(maxMinutes: 30).matches(r), isFalse);
      expect(const RecipeFilter(without: {FoodTrait.spicy}).matches(r), isFalse);
      expect(const RecipeFilter(maxKcal: 450, maxMinutes: 40).matches(r), isTrue);
    });
  });

  group('shopping list', () {
    test('merges the same food and converts kilograms', () {
      final list = ShoppingListBuilder.build([
        planned(now, ingredients: [ingredient('Ryža', amount: 200)]),
        planned(now, ingredients: [
          ingredient('Ryža', amount: 0.3, unit: MeasureUnit.kilogram),
          ingredient('Ryža', amount: 1, unit: MeasureUnit.piece),
        ]),
      ]);
      expect(list, hasLength(2));
      expect(list.firstWhere((i) => i.unit == MeasureUnit.gram).amount, 500);
    });

    test('skips eaten meals and admits unknown amounts', () {
      final list = ShoppingListBuilder.build([
        planned(now, consumedMealId: 'x', ingredients: [ingredient('Losos')]),
        planned(now, ingredients: [ingredient('Soľ', amount: null), ingredient('Soľ', amount: 5)]),
      ]);
      expect(list.single.name, 'Soľ');
      expect(list.single.amount, isNull);
    });
  });

  group('reminders', () {
    AppSettings settings(Map<ReminderKind, ReminderSetting> r) =>
        const AppSettings().copyWith(reminders: r);

    test('nothing is scheduled by default', () {
      expect(ReminderPlanner.repeating(const AppSettings(), now), isEmpty);
      expect(ReminderPlanner.plannedMeals(const AppSettings(), [planned(now)], now), isEmpty);
    });

    test('a passed time moves to the next day', () {
      final r = ReminderPlanner.repeating(
        settings({
          ReminderKind.meal: const ReminderSetting(enabled: true, hour: 9, minute: 0),
        }),
        now,
      );
      expect(r.single.at, DateTime(2026, 5, 21, 9));
    });

    test('weekly overview comes on Sunday', () {
      final r = ReminderPlanner.repeating(
        settings({
          ReminderKind.weeklySummary: const ReminderSetting(enabled: true, hour: 18, minute: 0),
        }),
        now,
      );
      expect(r.single.at, DateTime(2026, 5, 24, 18));
    });

    test('planned meals: open ones only, unique ids', () {
      final r = ReminderPlanner.plannedMeals(
        settings({
          ReminderKind.plannedMeal: const ReminderSetting(enabled: true, hour: 0, minute: 0),
        }),
        [
          planned(now.addDays(1).startOfDay),
          planned(now.addDays(2).startOfDay),
          planned(now.addDays(1).startOfDay, consumedMealId: 'x'),
          planned(now.addDays(-1).startOfDay),
          planned(now.addDays(30).startOfDay),
        ],
        now,
      );
      expect(r, hasLength(2));
      expect({for (final x in r) x.id}, hasLength(2));
    });
  });
}
