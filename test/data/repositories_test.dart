import 'dart:io';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter_test/flutter_test.dart';
import 'package:reflux_diary/core/extensions/date_time_x.dart';
import 'package:reflux_diary/data/database/app_database.dart';
import 'package:reflux_diary/features/food_diary/data/local_meal_repository.dart';
import 'package:reflux_diary/features/food_diary/domain/meal.dart';
import 'package:reflux_diary/features/food_diary/domain/meal_factory.dart';
import 'package:reflux_diary/features/food_diary/domain/meal_recognition.dart';
import 'package:reflux_diary/features/food_database/data/local_food_repository.dart';
import 'package:reflux_diary/features/meal_planner/data/local_planner_repository.dart';
import 'package:reflux_diary/features/meal_planner/domain/consume_planned_meal.dart';
import 'package:reflux_diary/features/meal_planner/domain/shopping_list.dart';
import 'package:reflux_diary/features/profile/data/local_profile_repository.dart';
import 'package:reflux_diary/features/profile/domain/user_profile.dart';
import 'package:reflux_diary/features/recipes/data/local_recipe_repository.dart';
import 'package:reflux_diary/features/recipes/domain/recipe.dart';
import 'package:reflux_diary/features/settings/data/local_settings_repository.dart';
import 'package:reflux_diary/features/settings/domain/app_settings.dart';
import 'package:reflux_diary/features/symptoms/data/local_symptom_repository.dart';
import 'package:reflux_diary/features/symptoms/domain/symptom.dart';
import 'package:reflux_diary/shared/models/food_enums.dart';
import 'package:reflux_diary/shared/models/nutrition.dart';

import '../support/builders.dart';

void main() {
  // Each test opens its own file; they are never shared.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  setUp(() => db = AppDatabase.memory());
  tearDown(() => db.close());

  final noon = DateTime(2026, 4, 6, 12, 30);

  test('meal keeps all its data', () async {
    final repo = LocalMealRepository(db);
    final m = meal(noon, name: 'Šošovica „na kyslo“', notes: 'a;b\n"c"', photo: 'x.jpg',
        ingredients: [
          ingredient('Šošovica', traits: {FoodTrait.acidic}, allergens: {Allergen.gluten}),
          ingredient('Neznáme', amount: null, values: Nutrition.unknown, traitsKnown: false),
        ]);
    await repo.saveMeal(m);
    final loaded = (await repo.getMealById(m.id))!;
    expect(loaded.name, m.name);
    expect(loaded.notes, m.notes);
    expect(loaded.consumedAt, noon);
    expect([for (final i in loaded.ingredients) i.name], ['Šošovica', 'Neznáme']);
    expect(loaded.ingredients.first.nutrition, m.ingredients.first.nutrition);
    expect(loaded.ingredients.first.traits, {FoodTrait.acidic});
    expect(loaded.ingredients.first.allergens, {Allergen.gluten});
    expect(loaded.ingredients.last.amount, isNull);
    expect(loaded.ingredients.last.traitsKnown, isFalse);
  });

  test('recognition of the photo is stored with the meal', () async {
    final repo = LocalMealRepository(db);
    final recognition = MealRecognition(
      modelId: 'food_classifier_v1',
      modelVersion: '1.0.0',
      analyzedAt: noon,
      confirmedFoodId: 'goulash',
      wasUncertain: true,
      candidates: const [
        RecognizedDish(foodId: 'chorba', name: 'Chorba', confidence: 0.4),
        RecognizedDish(foodId: 'goulash', name: 'Guláš', confidence: 0.31),
      ],
    );
    final m = meal(noon).copyWith(
      recognition: () => recognition,
      source: MealSource.scanner,
      ingredients: [ingredient('Cesnak').copyWith(isUncertain: true)],
    );
    await repo.saveMeal(m);
    final loaded = (await repo.getMealById(m.id))!;
    expect(loaded.recognition!.encode(), recognition.encode());
    expect(loaded.recognition!.confirmed!.name, 'Guláš');
    expect(loaded.recognition!.analyzedAt, noon);
    expect(loaded.ingredients.single.isUncertain, isTrue);
    // Eating it again is a new meal without a photo analysis of its own.
    expect(MealFactory.repeat(loaded).recognition, isNull);
    // Damaged metadata must not make the meal unreadable.
    await db.customStatement("UPDATE meals SET recognition = '{bad'");
    expect((await repo.getMealById(m.id))!.recognition, isNull);
  });

  test('clearing a field is stored', () async {
    final repo = LocalMealRepository(db);
    final m = meal(noon, photo: 'x.jpg');
    await repo.saveMeal(m);
    await repo.saveMeal(m.copyWith(photoPath: () => null, ingredients: []));
    final loaded = (await repo.getMealById(m.id))!;
    expect(loaded.photoPath, isNull);
    expect(loaded.ingredients, isEmpty);
  });

  test('deleted meal is hidden and can be restored by saving it', () async {
    final repo = LocalMealRepository(db);
    final m = meal(noon);
    await repo.saveMeal(m);
    await repo.deleteMeal(m.id);
    expect(await repo.getMeals(), isEmpty);
    await repo.saveMeal(m);
    expect((await repo.getMeals()).single.ingredients, hasLength(1));
  });

  test('watchers see changes', () async {
    final repo = LocalMealRepository(db);
    final counts = expectLater(
      repo.watchMeals().map((l) => l.length).distinct(),
      emitsInOrder([0, 1, 0]),
    );
    await pumpEventQueue();
    final m = meal(noon);
    await repo.saveMeal(m);
    await pumpEventQueue();
    await repo.deleteMeal(m.id);
    await counts;
  });

  test('symptom context survives, intensity outside 0–10 is refused', () async {
    final repo = LocalSymptomRepository(db);
    final s = SymptomEntry(
      id: 's1',
      typeId: 'heartburn',
      typeName: 'Pálenie záhy',
      intensity: 7,
      startedAt: noon,
      duration: const Duration(minutes: 45),
      medication: 'Antacidum',
      reliefAfterMedication: MedicationRelief.partial,
      context: SymptomContext(
        stress: 4,
        sleepQuality: 2,
        activity: ActivityLevel.light,
        position: BodyPosition.lying,
        lastMealAt: noon.subtract(const Duration(hours: 1)),
        sleepHours: 6.5,
      ),
      createdAt: created,
      updatedAt: created,
    );
    await repo.saveEntry(s);
    final loaded = (await repo.getEntries()).single;
    expect(loaded.duration, s.duration);
    expect(loaded.reliefAfterMedication, MedicationRelief.partial);
    expect(loaded.context.position, BodyPosition.lying);
    expect(loaded.context.sleepHours, 6.5);
    expect(loaded.context.bedtimeAt, isNull);
    await expectLater(repo.saveEntry(symptom(noon, intensity: 11)), throwsException);
    expect(await repo.getEntries(), hasLength(1));
  });

  test('recipe user data is separate from the recipe', () async {
    final repo = LocalRecipeRepository(db);
    final r = recipe('Kaša');
    await repo.saveRecipe(r);
    await repo.saveUserData(
        r.id, const RecipeUserData(isFavorite: true, rating: 5, note: 'Menej soli'));
    await repo.saveRecipe(r);
    var loaded = (await repo.getRecipeById(r.id))!;
    expect(loaded.userData.isFavorite, isTrue);
    expect(loaded.userData.rating, 5);
    await repo.saveUserData(r.id, loaded.userData.copyWith(rating: () => null));
    loaded = (await repo.getRecipeById(r.id))!;
    expect(loaded.userData.rating, isNull);
    expect(loaded.userData.note, 'Menej soli');
  });

  test('foods: pH, favourite and deletion', () async {
    final repo = LocalFoodRepository(db);
    await repo.saveFood(food('Citrón', ph: 2.3));
    await repo.setFavorite('food-Citrón', isFavorite: true);
    final f = (await repo.getFoodById('food-Citrón'))!;
    expect((f.ph, f.isFavorite), (2.3, true));
    await repo.deleteFood(f.id);
    expect(await repo.getAllFoods(), isEmpty);
  });

  test('eating a planned meal creates one linked diary entry', () async {
    final planner = LocalPlannerRepository(db);
    final meals = LocalMealRepository(db);
    final consume = ConsumePlannedMeal(planner, meals);
    final p = planned(DateTime(2026, 4, 6), name: 'Losos');
    await planner.savePlannedMeal(p);
    final m = await consume(p);
    final stored = (await planner.getPlannedMeals()).single;
    expect(stored.consumedMealId, m.id);
    expect(m.consumedAt.isSameDay(p.day), isTrue);
    expect((await meals.getMeals()).single.name, 'Losos');
    await consume(stored);
    expect(await meals.getMeals(), hasLength(1));
  });

  test('shopping ticks belong to a week', () async {
    final repo = LocalPlannerRepository(db);
    final week = DateTime(2026, 4, 6);
    await repo.saveShoppingItem(
        week, const ShoppingItem(key: 'ryza|gram', name: 'Ryža', isChecked: true));
    expect((await repo.watchShoppingState(week).first).single.isChecked, isTrue);
    expect(await repo.watchShoppingState(week.addDays(7)).first, isEmpty);
  });

  test('profile and settings', () async {
    final profiles = LocalProfileRepository(db);
    expect(await profiles.getProfile(), isNull);
    await profiles.saveProfile(UserProfile(
      id: 'me',
      nickname: 'Janka',
      weightKg: 61.5,
      allergens: const {Allergen.milk},
      createdAt: created,
      updatedAt: created,
    ));
    final p = (await profiles.getProfile())!;
    expect((p.nickname, p.weightKg, p.age), ('Janka', 61.5, null));
    expect(p.allergens, {Allergen.milk});

    final repo = LocalSettingsRepository(db);
    expect((await repo.getSettings()).onboardingDone, isFalse);
    await repo.saveSettings(const AppSettings().copyWith(
      themeMode: AppThemeMode.dark,
      symptomWindowHours: 6,
      reminders: {ReminderKind.meal: const ReminderSetting(enabled: true, hour: 7, minute: 5)},
    ));
    final s = await repo.getSettings();
    expect((s.themeMode, s.symptomWindowHours), (AppThemeMode.dark, 6));
    expect(s.reminder(ReminderKind.meal).minute, 5);
  });

  test('demo data can be removed without touching own records', () async {
    final meals = LocalMealRepository(db);
    final symptoms = LocalSymptomRepository(db);
    final plans = LocalPlannerRepository(db);
    await meals.saveMeals([meal(noon, isDemo: true), meal(noon, name: 'Moje')]);
    await symptoms.saveEntries([symptom(noon, isDemo: true), symptom(noon, intensity: 1)]);
    await plans.savePlannedMeals([planned(noon, isDemo: true), planned(noon, name: 'Môj')]);
    await db.deleteDemoData();
    expect((await meals.getMeals()).single.name, 'Moje');
    expect((await symptoms.getEntries()).single.intensity, 1);
    expect((await plans.getPlannedMeals()).single.name, 'Môj');
    // Ingredients of deleted meals go with them.
    expect(await db.select(db.mealIngredients).get(), hasLength(1));
  });

  group('file database', () {
    late Directory dir;
    late File file;
    setUp(() async {
      dir = await Directory.systemTemp.createTemp('reflux_test');
      file = File('${dir.path}/db.sqlite');
    });
    tearDown(() => dir.delete(recursive: true));

    test('data survives a restart', () async {
      final first = AppDatabase.file(file);
      await LocalMealRepository(first).saveMeal(meal(noon, name: 'Trvalé'));
      await first.close();
      final second = AppDatabase.file(file);
      expect((await LocalMealRepository(second).getMeals()).single.name, 'Trvalé');
      await second.close();
    });

    test('upgrade from schema 1 keeps data, adds indexes and columns', () async {
      final old = AppDatabase.file(file);
      await LocalMealRepository(old).saveMeal(meal(noon, name: 'Staré'));
      final indexes = await old
          .customSelect("SELECT name FROM sqlite_master WHERE type='index' AND name LIKE 'idx_%'")
          .get();
      expect(indexes, isNotEmpty);
      for (final i in indexes) {
        await old.customStatement('DROP INDEX ${i.data['name']}');
      }
      await old.customStatement('ALTER TABLE meals DROP COLUMN recognition');
      for (final t in ['meal_ingredients', 'recipe_ingredients', 'planned_meal_ingredients']) {
        await old.customStatement('ALTER TABLE $t DROP COLUMN is_uncertain');
      }
      await old.customStatement('PRAGMA user_version = 1');
      await old.close();

      final upgraded = AppDatabase.file(file);
      expect((await LocalMealRepository(upgraded).getMeals()).single.name, 'Staré');
      final after = await upgraded
          .customSelect("SELECT name FROM sqlite_master WHERE type='index' AND name LIKE 'idx_%'")
          .get();
      expect(after, hasLength(indexes.length));
      // The new columns work, not only exist.
      await LocalMealRepository(upgraded).saveMeal(
        meal(noon, id: 'novy', ingredients: [ingredient('Cesnak').copyWith(isUncertain: true)]),
      );
      final saved = await LocalMealRepository(upgraded).getMealById('novy');
      expect(saved!.ingredients.single.isUncertain, isTrue);
      await upgraded.close();
    });

    test('wipe leaves no trace of the text in the file', () async {
      final d = AppDatabase.file(file);
      await LocalMealRepository(d).saveMeal(meal(noon, name: 'TajnyZaznam'));
      await d.wipe();
      expect(await LocalMealRepository(d).getMeals(), isEmpty);
      await d.close();
      expect(String.fromCharCodes(await file.readAsBytes()), isNot(contains('TajnyZaznam')));
    });
  });
}
