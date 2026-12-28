import '../../../core/l10n/tr.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/ingredient.dart';
import '../../../shared/models/nutrition.dart';
import 'meal_recognition.dart';

/// Subjective size of the portion; the weight comes from the ingredients.
enum PortionSize {
  small('Malá'),
  normal('Bežná'),
  large('Veľká');

  const PortionSize(this._label);

  final String _label;

  String get label => tr(_label);
}

enum MealSource { manual, scanner, recipe, planner, repeat }

/// Something that was actually eaten. Plans live in `PlannedMeal`.
class Meal {
  const Meal({
    required this.id,
    required this.name,
    required this.consumedAt,
    required this.category,
    required this.createdAt,
    required this.updatedAt,
    this.ingredients = const [],
    this.portionSize = PortionSize.normal,
    this.preparationMethod,
    this.photoPath,
    this.notes = '',
    this.recipeId,
    this.source = MealSource.manual,
    this.recognition,
    this.isDemo = false,
  });

  final String id;
  final String name;
  final DateTime consumedAt;
  final MealCategory category;
  final List<Ingredient> ingredients;
  final PortionSize portionSize;
  final PreparationMethod? preparationMethod;

  /// File name inside the app's private photo directory.
  final String? photoPath;
  final String notes;
  final String? recipeId;
  final MealSource source;

  /// Set when the name was suggested from the photo.
  final MealRecognition? recognition;
  final bool isDemo;
  final DateTime createdAt;
  final DateTime updatedAt;

  NutritionSummary get nutritionalValues => ingredients.nutrition;

  Meal copyWith({
    String? id,
    String? name,
    DateTime? consumedAt,
    MealCategory? category,
    List<Ingredient>? ingredients,
    PortionSize? portionSize,
    PreparationMethod? Function()? preparationMethod,
    String? Function()? photoPath,
    String? notes,
    MealSource? source,
    MealRecognition? Function()? recognition,
    bool? isDemo,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      Meal(
        id: id ?? this.id,
        name: name ?? this.name,
        consumedAt: consumedAt ?? this.consumedAt,
        category: category ?? this.category,
        ingredients: ingredients ?? this.ingredients,
        portionSize: portionSize ?? this.portionSize,
        preparationMethod:
            preparationMethod == null ? this.preparationMethod : preparationMethod(),
        photoPath: photoPath == null ? this.photoPath : photoPath(),
        notes: notes ?? this.notes,
        recipeId: recipeId,
        source: source ?? this.source,
        recognition: recognition == null ? this.recognition : recognition(),
        isDemo: isDemo ?? this.isDemo,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}
