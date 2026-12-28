import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/utils/ids.dart';
import '../../../shared/models/ingredient.dart';
import '../../food_database/domain/food.dart';
import '../../food_diary/domain/meal.dart';
import '../../food_diary/domain/meal_factory.dart';
import '../../food_diary/domain/meal_recognition.dart';
import '../../recipes/domain/recipe.dart';
import '../domain/food_recognition.dart';

enum ScanStep { home, preview, analysis, dish, ingredients, profile, save }

/// One scan from the photo to the diary. Nothing is stored in the diary
/// before the last step.
class ScanState {
  const ScanState({
    this.step = ScanStep.home,
    this.photo,
    this.result,
    this.error,
    this.selected,
    this.meal,
  });

  final ScanStep step;

  /// File name in the private photo storage.
  final String? photo;

  /// Null when the user went on without recognition.
  final FoodRecognitionResult? result;

  /// Set when the analysis failed.
  final Object? error;

  /// Dish the user confirmed. Null means a name of their own.
  final FoodPrediction? selected;

  /// Draft of the diary entry, from the dish step on.
  final Meal? meal;

  ScanState copyWith({
    ScanStep? step,
    FoodRecognitionResult? result,
    Object? Function()? error,
    FoodPrediction? Function()? selected,
    Meal? meal,
  }) =>
      ScanState(
        step: step ?? this.step,
        photo: photo,
        result: result ?? this.result,
        error: error == null ? this.error : error(),
        selected: selected == null ? this.selected : selected(),
        meal: meal ?? this.meal,
      );
}

final scanControllerProvider =
    NotifierProvider<ScanController, ScanState>(ScanController.new);

/// Loads the model when the scanner opens, so problems show up before a photo
/// is taken.
final modelStatusProvider = FutureProvider.autoDispose<ModelStatus>((ref) async {
  final service = ref.watch(foodRecognitionServiceProvider);
  try {
    await service.initialize();
  } catch (_) {
    // The status carries the reason.
  }
  return service.getModelStatus();
});

class ScanController extends Notifier<ScanState> {
  /// Tells a running analysis that nobody waits for it any more.
  int _run = 0;

  @override
  ScanState build() => const ScanState();

  void usePhoto(String photo) {
    final old = state.photo;
    _run++;
    state = ScanState(step: ScanStep.preview, photo: photo);
    if (old != null && old != photo) unawaited(_deletePhoto(old));
  }

  Future<void> analyze() async {
    final photo = state.photo;
    if (photo == null) return;
    final run = ++_run;
    state = ScanState(step: ScanStep.analysis, photo: photo);
    try {
      final file = ref.read(photoStorageProvider).resolve(photo);
      if (file == null) throw const RecognitionException('Fotografia sa nenašla.');
      final result = await ref.read(foodRecognitionServiceProvider).recognizeFood(file.path);
      if (run != _run) return;
      state = state.copyWith(step: ScanStep.dish, result: result, meal: _draft(photo));
      // Only a clear result is preselected; otherwise the user has to choose.
      if (!result.isUncertain) selectDish(result.predictions.first);
    } catch (e) {
      if (run == _run) state = state.copyWith(error: () => e);
    }
  }

  void skipRecognition() {
    final photo = state.photo;
    if (photo == null) return;
    _run++;
    state = ScanState(step: ScanStep.dish, photo: photo, meal: _draft(photo));
  }

  /// Stops waiting and returns to the photo.
  void cancelAnalysis() {
    _run++;
    state = ScanState(step: ScanStep.preview, photo: state.photo);
  }

  static Meal _draft(String photo) =>
      MealFactory.blank().copyWith(photoPath: () => photo, source: MealSource.scanner);

  void selectDish(FoodPrediction dish) => state = state.copyWith(
        selected: () => dish,
        meal: state.meal!.copyWith(name: dish.localizedLabel),
      );

  /// "Guláš od mamy" still is the suggested goulash, "Kura" is not.
  void setName(String name) {
    final dish = state.selected?.localizedLabel.toLowerCase();
    final kept = dish != null && name.toLowerCase().contains(dish);
    state = state.copyWith(
      selected: () => kept ? state.selected : null,
      meal: state.meal!.copyWith(name: name),
    );
  }

  void updateMeal(Meal meal) => state = state.copyWith(meal: meal);

  void setIngredients(List<Ingredient> items) =>
      updateMeal(state.meal!.copyWith(ingredients: items));

  /// Takes over a recipe as a guess: every item stays marked as uncertain
  /// until the user confirms it.
  void adoptRecipe(Recipe recipe, double servings) {
    final source = MealFactory.fromRecipe(recipe, servings: servings);
    final meal = state.meal!;
    updateMeal(meal.copyWith(
      ingredients: [
        ...meal.ingredients,
        for (final i in source.ingredients) i.copyWith(isUncertain: true),
      ],
      preparationMethod: () => meal.preparationMethod ?? source.preparationMethod,
    ));
  }

  void goTo(ScanStep step) => state = state.copyWith(step: step);

  /// One step back; from the photo it means giving up.
  void back() {
    switch (state.step) {
      case ScanStep.home:
        break;
      case ScanStep.preview:
        discard();
      case ScanStep.analysis || ScanStep.dish:
        cancelAnalysis();
      case ScanStep.ingredients || ScanStep.profile || ScanStep.save:
        goTo(ScanStep.values[state.step.index - 1]);
    }
  }

  void discard() {
    final photo = state.photo;
    _run++;
    state = const ScanState();
    if (photo != null) unawaited(_deletePhoto(photo));
  }

  Future<void> _deletePhoto(String photo) async {
    try {
      await ref.read(photoStorageProvider).delete(photo);
    } catch (_) {
      // Unused photos are also removed when the app starts.
    }
  }

  Meal buildMeal() {
    final meal = state.meal!;
    final result = state.result;
    if (meal.name.trim().isEmpty) throw const ValidationException('Zadaj názov jedla.');
    final now = DateTime.now();
    return meal.copyWith(
      name: meal.name.trim(),
      notes: meal.notes.trim(),
      createdAt: now,
      updatedAt: now,
      recognition: () => result == null
          ? null
          : MealRecognition(
              modelId: result.modelId,
              modelVersion: result.modelVersion,
              analyzedAt: result.analyzedAt,
              wasUncertain: result.isUncertain,
              confirmedFoodId: state.selected?.foodId,
              candidates: [
                for (final p in result.predictions)
                  RecognizedDish(
                    foodId: p.foodId,
                    name: p.localizedLabel,
                    confidence: p.confidence,
                  ),
              ],
            ),
    );
  }

  /// Saves the entry and starts over. Returns its id.
  Future<String> save() async {
    final meal = buildMeal();
    await ref.read(mealRepositoryProvider).saveMeal(meal);
    _run++;
    state = const ScanState();
    return meal.id;
  }
}

/// What a dish usually contains, from the app's own data. The photo does not
/// show it, so the user decides about every item.
class DishSuggestions {
  const DishSuggestions({this.foods = const [], this.recipe});

  final List<Food> foods;
  final Recipe? recipe;

  bool get isEmpty => foods.isEmpty && recipe == null;
}

final dishSuggestionsProvider = Provider<DishSuggestions>((ref) {
  final (dish, items) = ref.watch(
    scanControllerProvider.select((s) => (s.selected, s.meal?.ingredients)),
  );
  if (dish == null) return const DishSuggestions();
  final foods = ref.watch(foodByIdProvider);
  final recipes = ref.watch(recipesProvider).value ?? const <Recipe>[];
  final used = {for (final i in items ?? const <Ingredient>[]) i.foodId};
  final recipeId = dish.recipeKey == null ? null : seedRecipeId(dish.recipeKey!);
  return DishSuggestions(
    foods: [
      for (final key in dish.typicalFoodKeys)
        if (foods[seedFoodId(key)] case final food? when !used.contains(food.id)) food,
    ],
    recipe: recipes.where((r) => r.id == recipeId).firstOrNull,
  );
});
