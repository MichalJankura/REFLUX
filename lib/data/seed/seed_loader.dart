import 'dart:convert';

import 'package:flutter/services.dart';

import '../../core/utils/ids.dart';
import '../../features/food_database/data/food_csv_codec.dart';
import '../../features/food_database/domain/food.dart';
import '../../features/food_database/domain/food_repository.dart';
import '../../features/food_database/domain/ingredient_calculator.dart';
import '../../features/recipes/domain/recipe.dart';
import '../../features/recipes/domain/recipe_repository.dart';
import '../../features/symptoms/domain/symptom.dart';
import '../../features/symptoms/domain/symptom_repository.dart';
import '../../shared/models/food_enums.dart';

/// Loads the reference data the app needs even with an empty diary.
class SeedLoader {
  const SeedLoader({
    required this.foods,
    required this.recipes,
    required this.symptoms,
    this.bundle,
  });

  final FoodRepository foods;
  final RecipeRepository recipes;
  final SymptomRepository symptoms;
  final AssetBundle? bundle;

  static const _source = 'Demonštračná kolekcia Reflux Diary (orientačné hodnoty)';

  static const symptomNames = {
    'heartburn': 'Pálenie záhy',
    'acid_reflux': 'Kyslý reflux',
    'regurgitation': 'Horký návrat obsahu žalúdka',
    'nausea': 'Nevoľnosť',
    'bloating': 'Nafúknutie',
    'fullness': 'Pocit plnosti',
    'stomach_pain': 'Bolesť žalúdka',
    'burping': 'Grganie',
    'throat': 'Podráždenie hrdla',
    'cough': 'Kašeľ',
  };

  /// Adds whatever is missing. Existing rows, including user changes such as
  /// favourites, are left alone.
  Future<void> ensureLoaded() async {
    // Checked one by one: the system may stop the app during its first start.
    await symptoms.addMissingTypes([
      for (final (index, MapEntry(:key, :value)) in symptomNames.entries.indexed)
        SymptomType(
          id: seedSymptomTypeId(key),
          name: value,
          isCustom: false,
          sortOrder: index,
        ),
    ]);
    var library = await foods.getAllFoods();
    if (!library.any((f) => !f.isCustom)) {
      library = await loadFoods();
      await foods.saveFoods(library);
    }
    if (!(await recipes.getRecipes()).any((r) => !r.isCustom)) {
      await recipes.saveRecipes(await loadRecipes(library));
    }
  }

  Future<List<Food>> loadFoods() async {
    final csv = await (bundle ?? rootBundle).loadString('assets/seed/foods.csv');
    final result = FoodCsvCodec.decode(
      csv,
      isCustom: false,
      source: _source,
      confidence: DataConfidence.demo,
    );
    assert(result.errors.isEmpty, result.errors.join('\n'));
    return result.foods;
  }

  Future<List<Recipe>> loadRecipes(List<Food> library) async {
    final raw = await (bundle ?? rootBundle).loadString('assets/seed/recipes.json');
    final byId = {for (final f in library) f.id: f};
    final now = DateTime.now();
    final root = jsonDecode(raw) as Map<String, Object?>;
    return [
      for (final item in (root['recipes']! as List).cast<Map<String, Object?>>())
        Recipe(
          id: seedRecipeId(item['key']! as String),
          title: item['title']! as String,
          description: item['description']! as String,
          category: enumByName(
            RecipeCategory.values,
            item['category'] as String?,
            RecipeCategory.main,
          ),
          preparationMinutes: item['minutes'] as int?,
          servings: item['servings']! as int,
          preparationMethod:
              enumByNameOrNull(PreparationMethod.values, item['method'] as String?),
          rating: (item['rating'] as num?)?.toDouble(),
          likesCount: item['likes'] as int? ?? 0,
          author: 'Ukážková kolekcia',
          isCustom: false,
          steps: (item['steps']! as List).cast<String>(),
          ingredients: [
            for (final i in (item['ingredients']! as List).cast<Map<String, Object?>>())
              if (byId[seedFoodId(i['food']! as String)] case final food?)
                IngredientCalculator.fromFood(
                  food,
                  (i['amount']! as num).toDouble(),
                  MeasureUnit.parse(i['unit']! as String) ?? MeasureUnit.gram,
                ),
          ],
          createdAt: now,
          updatedAt: now,
        ),
    ];
  }
}
