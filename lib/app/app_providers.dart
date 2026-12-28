import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/services/auth_service.dart';
import '../core/services/file_exchange.dart';
import '../core/services/notification_service.dart';
import '../core/services/photo_picker.dart';
import '../core/services/photo_storage.dart';
import '../core/services/sync_service.dart';
import '../data/database/app_database.dart';
import '../data/seed/demo_data_generator.dart';
import '../data/seed/seed_loader.dart';
import '../features/analytics/domain/analytics_engine.dart';
import '../features/food_database/data/local_food_repository.dart';
import '../features/food_database/domain/food.dart';
import '../features/food_database/domain/food_repository.dart';
import '../features/food_diary/data/local_meal_repository.dart';
import '../features/food_diary/domain/meal.dart';
import '../features/food_diary/domain/meal_repository.dart';
import '../features/food_scanner/data/litert_food_recognition_service.dart';
import '../features/food_scanner/domain/food_recognition.dart';
import '../features/meal_planner/data/local_planner_repository.dart';
import '../features/meal_planner/domain/consume_planned_meal.dart';
import '../features/meal_planner/domain/planned_meal.dart';
import '../features/meal_planner/domain/planner_repository.dart';
import '../features/profile/data/local_profile_repository.dart';
import '../features/profile/domain/profile_repository.dart';
import '../features/profile/domain/user_profile.dart';
import '../features/recipes/data/local_recipe_repository.dart';
import '../features/recipes/domain/recipe.dart';
import '../features/recipes/domain/recipe_repository.dart';
import '../features/recommendations/data/local_recommendation_repository.dart';
import '../features/recommendations/domain/recommendation_engine.dart';
import '../features/recommendations/domain/recommendation_repository.dart';
import '../features/settings/data/local_settings_repository.dart';
import '../features/settings/domain/app_settings.dart';
import '../features/settings/domain/settings_repository.dart';
import '../features/symptoms/data/local_symptom_repository.dart';
import '../features/symptoms/domain/symptom.dart';
import '../features/symptoms/domain/symptom_repository.dart';

// Composition root. Swapping a local implementation for a cloud one happens
// here and nowhere else.

/// Overridden in bootstrap once the storage location is known.
final databaseProvider = Provider<AppDatabase>((_) => throw UnimplementedError());
final photoStorageProvider = Provider<PhotoStorage>((_) => throw UnimplementedError());

final authServiceProvider = Provider<AuthService>((_) => const LocalAuth());
final syncServiceProvider = Provider<SyncService>((_) => const DisabledSyncService());
final fileExchangeProvider = Provider<FileExchange>((_) => const SystemFileExchange());
final photoPickerProvider = Provider<PhotoPicker>((_) => SystemPhotoPicker());
final notificationServiceProvider =
    Provider<NotificationService>((_) => LocalNotificationService());

/// Always the real model. Without it the scanner reports an error; it never
/// switches to simulated results on its own.
final foodRecognitionServiceProvider = Provider<FoodRecognitionService>((ref) {
  final service = LiteRTFoodRecognitionService();
  ref.onDispose(service.dispose);
  return service;
});

final foodRepositoryProvider =
    Provider<FoodRepository>((ref) => LocalFoodRepository(ref.watch(databaseProvider)));
final mealRepositoryProvider =
    Provider<MealRepository>((ref) => LocalMealRepository(ref.watch(databaseProvider)));
final symptomRepositoryProvider =
    Provider<SymptomRepository>((ref) => LocalSymptomRepository(ref.watch(databaseProvider)));
final recipeRepositoryProvider =
    Provider<RecipeRepository>((ref) => LocalRecipeRepository(ref.watch(databaseProvider)));
final plannerRepositoryProvider =
    Provider<PlannerRepository>((ref) => LocalPlannerRepository(ref.watch(databaseProvider)));
final profileRepositoryProvider =
    Provider<ProfileRepository>((ref) => LocalProfileRepository(ref.watch(databaseProvider)));
final settingsRepositoryProvider =
    Provider<SettingsRepository>((ref) => LocalSettingsRepository(ref.watch(databaseProvider)));
final recommendationRepositoryProvider = Provider<RecommendationRepository>(
  (ref) => LocalRecommendationRepository(ref.watch(databaseProvider)),
);

// Live data.

final foodsProvider =
    StreamProvider<List<Food>>((ref) => ref.watch(foodRepositoryProvider).watchAllFoods());
final mealsProvider =
    StreamProvider<List<Meal>>((ref) => ref.watch(mealRepositoryProvider).watchMeals());
final symptomsProvider = StreamProvider<List<SymptomEntry>>(
  (ref) => ref.watch(symptomRepositoryProvider).watchEntries(),
);
final symptomTypesProvider = StreamProvider<List<SymptomType>>(
  (ref) => ref.watch(symptomRepositoryProvider).watchTypes(),
);
final recipesProvider =
    StreamProvider<List<Recipe>>((ref) => ref.watch(recipeRepositoryProvider).watchRecipes());
final plannedMealsProvider = StreamProvider<List<PlannedMeal>>(
  (ref) => ref.watch(plannerRepositoryProvider).watchPlannedMeals(),
);
final profileProvider =
    StreamProvider<UserProfile?>((ref) => ref.watch(profileRepositoryProvider).watchProfile());
final settingsProvider =
    StreamProvider<AppSettings>((ref) => ref.watch(settingsRepositoryProvider).watchSettings());
final dismissedRecommendationsProvider = StreamProvider<Set<String>>(
  (ref) => ref.watch(recommendationRepositoryProvider).watchDismissed(),
);

final foodByIdProvider = Provider<Map<String, Food>>(
  (ref) => {for (final f in ref.watch(foodsProvider).value ?? const <Food>[]) f.id: f},
);

/// Changes at midnight are picked up when the app returns to the foreground.
final clockProvider = NotifierProvider<Clock, DateTime>(Clock.new);

class Clock extends Notifier<DateTime> {
  @override
  DateTime build() => DateTime.now();

  void refresh() => state = DateTime.now();
}

// Derived logic.

final _windowProvider = Provider<Duration>(
  (ref) => Duration(
    hours: ref.watch(settingsProvider.select((s) => s.value?.symptomWindowHours ?? 4)),
  ),
);

final analyticsEngineProvider = Provider<AsyncValue<AnalyticsEngine>>((ref) {
  final meals = ref.watch(mealsProvider);
  final symptoms = ref.watch(symptomsProvider);
  final window = ref.watch(_windowProvider);
  return combine2(
    meals,
    symptoms,
    (m, s) => AnalyticsEngine(meals: m, symptoms: s, window: window),
  );
});

final recommendationEngineProvider = Provider<AsyncValue<RecommendationEngine>>((ref) {
  final foods = ref.watch(foodsProvider);
  final recipes = ref.watch(recipesProvider);
  final profile = ref.watch(profileProvider);
  final window = ref.watch(_windowProvider);
  final now = ref.watch(clockProvider);
  final diary = combine2(ref.watch(mealsProvider), ref.watch(symptomsProvider), (m, s) => (m, s));
  return combine2(
    diary,
    combine2(foods, recipes, (f, r) => (f, r)),
    (d, lib) => RecommendationEngine(
      meals: d.$1,
      symptoms: d.$2,
      foods: lib.$1,
      recipes: lib.$2,
      profile: profile.value,
      window: window,
      now: now,
    ),
  );
});

AsyncValue<R> combine2<A, B, R>(AsyncValue<A> a, AsyncValue<B> b, R Function(A, B) build) {
  if (a.hasError && !a.hasValue) return AsyncError(a.error!, a.stackTrace!);
  if (b.hasError && !b.hasValue) return AsyncError(b.error!, b.stackTrace!);
  if (!a.hasValue || !b.hasValue) return const AsyncLoading();
  return AsyncData(build(a.value as A, b.value as B));
}

final consumePlannedMealProvider = Provider<ConsumePlannedMeal>(
  (ref) => ConsumePlannedMeal(
    ref.watch(plannerRepositoryProvider),
    ref.watch(mealRepositoryProvider),
  ),
);

final seedLoaderProvider = Provider<SeedLoader>(
  (ref) => SeedLoader(
    foods: ref.watch(foodRepositoryProvider),
    recipes: ref.watch(recipeRepositoryProvider),
    symptoms: ref.watch(symptomRepositoryProvider),
  ),
);

/// Whole-app data operations used by onboarding and settings.
final dataControllerProvider = Provider<DataController>(DataController.new);

class DataController {
  DataController(this._ref);

  final Ref _ref;

  Future<void> loadDemoData() async {
    final data = DemoDataGenerator(
      foods: await _ref.read(foodRepositoryProvider).getAllFoods(),
      recipes: await _ref.read(recipeRepositoryProvider).getRecipes(),
    ).generate();
    await deleteDemoData();
    await _ref.read(mealRepositoryProvider).saveMeals(data.meals);
    await _ref.read(symptomRepositoryProvider).saveEntries(data.symptoms);
    await _ref.read(plannerRepositoryProvider).savePlannedMeals(data.plan);
  }

  Future<void> deleteDemoData() => _ref.read(databaseProvider).deleteDemoData();

  /// Removes every record and photo, then restores the reference data only.
  Future<void> deleteEverything() async {
    await _ref.read(notificationServiceProvider).cancelAll();
    await _ref.read(photoStorageProvider).deleteAll();
    await _ref.read(databaseProvider).wipe();
    await _ref.read(seedLoaderProvider).ensureLoaded();
  }

  Future<void> completeOnboarding({required String nickname, required bool withDemo}) async {
    final now = DateTime.now();
    final existing = await _ref.read(profileRepositoryProvider).getProfile();
    await _ref.read(profileRepositoryProvider).saveProfile(
          (existing ??
                  UserProfile(
                    id: _ref.read(authServiceProvider).currentUserId,
                    createdAt: now,
                    updatedAt: now,
                  ))
              .copyWith(nickname: nickname, updatedAt: now),
        );
    if (withDemo) await loadDemoData();
    final settings = await _ref.read(settingsRepositoryProvider).getSettings();
    await _ref
        .read(settingsRepositoryProvider)
        .saveSettings(settings.copyWith(onboardingDone: true));
  }
}
