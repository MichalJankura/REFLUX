import '../../../core/l10n/tr.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/ingredient.dart';
import '../../../shared/models/nutrition.dart';

enum RecipeCategory {
  breakfast('Raňajky'),
  soup('Polievky'),
  main('Hlavné jedlá'),
  side('Prílohy a šaláty'),
  snack('Desiaty a olovranty'),
  dessert('Dezerty'),
  drink('Nápoje');

  const RecipeCategory(this._label);

  final String _label;

  String get label => tr(_label);

  /// Planner slots the category fits best.
  Set<MealCategory> get suitableFor => switch (this) {
        breakfast => {MealCategory.breakfast},
        soup => {MealCategory.lunch, MealCategory.dinner},
        main => {MealCategory.lunch, MealCategory.dinner},
        side => {MealCategory.dinner, MealCategory.lunch},
        snack || dessert || drink => {MealCategory.morningSnack, MealCategory.afternoonSnack},
      };
}

class Recipe {
  const Recipe({
    required this.id,
    required this.title,
    required this.category,
    required this.servings,
    required this.createdAt,
    required this.updatedAt,
    this.description = '',
    this.imagePath,
    this.ingredients = const [],
    this.steps = const [],
    this.preparationMinutes,
    this.preparationMethod,
    this.author = '',
    this.rating,
    this.likesCount = 0,
    this.isCustom = true,
    this.userData = const RecipeUserData(),
  });

  final String id;
  final String title;
  final String description;
  final String? imagePath;

  /// Amounts for all [servings] together.
  final List<Ingredient> ingredients;
  final List<String> steps;
  final int? preparationMinutes;
  final PreparationMethod? preparationMethod;
  final int servings;
  final RecipeCategory category;
  final String author;

  /// Sample rating of a bundled recipe; there is no real community yet.
  final double? rating;
  final int likesCount;
  final bool isCustom;
  final RecipeUserData userData;
  final DateTime createdAt;
  final DateTime updatedAt;

  NutritionSummary get nutritionPerServing => ingredients.nutrition.scale(1 / servings);

  List<Ingredient> get ingredientsPerServing => ingredients.scaled(1 / servings);

  Recipe copyWith({
    String? id,
    String? title,
    List<Ingredient>? ingredients,
    String? author,
    bool? isCustom,
    RecipeUserData? userData,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      Recipe(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description,
        imagePath: imagePath,
        ingredients: ingredients ?? this.ingredients,
        steps: steps,
        preparationMinutes: preparationMinutes,
        preparationMethod: preparationMethod,
        servings: servings,
        category: category,
        author: author ?? this.author,
        rating: isCustom ?? this.isCustom ? null : rating,
        likesCount: isCustom ?? this.isCustom ? 0 : likesCount,
        isCustom: isCustom ?? this.isCustom,
        userData: userData ?? this.userData,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}

/// The user's own relationship to a recipe, stored separately because it will
/// belong to an account rather than to the recipe once there is a backend.
class RecipeUserData {
  const RecipeUserData({
    this.isFavorite = false,
    this.isLiked = false,
    this.rating,
    this.note = '',
  });

  final bool isFavorite;
  final bool isLiked;

  /// 1–5.
  final int? rating;
  final String note;

  RecipeUserData copyWith({
    bool? isFavorite,
    bool? isLiked,
    int? Function()? rating,
    String? note,
  }) =>
      RecipeUserData(
        isFavorite: isFavorite ?? this.isFavorite,
        isLiked: isLiked ?? this.isLiked,
        rating: rating == null ? this.rating : rating(),
        note: note ?? this.note,
      );
}
