import 'package:drift/drift.dart';


// Conventions, chosen so the schema maps 1:1 onto PostgreSQL later:
//  * text UUID primary keys, never autoincrement
//  * created_at / updated_at / deleted_at (soft delete) on synced records
//  * timestamps stored as ISO-8601 UTC text
//  * enums stored by name, small sets as JSON arrays

mixin SyncColumns on Table {
  TextColumn get id => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

mixin NutritionColumns on Table {
  RealColumn get kcal => real().nullable()();
  RealColumn get protein => real().nullable()();
  RealColumn get carbs => real().nullable()();
  RealColumn get sugars => real().nullable()();
  RealColumn get fat => real().nullable()();
  RealColumn get saturatedFat => real().nullable()();
  RealColumn get fiber => real().nullable()();
  RealColumn get salt => real().nullable()();
  RealColumn get caffeine => real().nullable()();
}

/// Shared shape of meal, recipe and plan ingredients.
mixin IngredientColumns on Table {
  TextColumn get id => text()();
  IntColumn get position => integer()();
  TextColumn get foodId => text().nullable()();
  TextColumn get name => text()();
  RealColumn get amount => real().nullable()();
  TextColumn get unit => text()();
  RealColumn get baseAmount => real().nullable()();
  TextColumn get traits => text().withDefault(const Constant('[]'))();
  BoolColumn get traitsKnown => boolean().withDefault(const Constant(false))();
  TextColumn get allergens => text().withDefault(const Constant('[]'))();
  BoolColumn get isUncertain => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('FoodRow')
class Foods extends Table with SyncColumns, NutritionColumns {
  TextColumn get name => text()();
  TextColumn get altNames => text().withDefault(const Constant('[]'))();
  TextColumn get category => text()();
  TextColumn get basis => text()();
  TextColumn get traits => text().withDefault(const Constant('[]'))();
  BoolColumn get traitsKnown => boolean().withDefault(const Constant(false))();
  RealColumn get ph => real().nullable()();
  TextColumn get allergens => text().withDefault(const Constant('[]'))();
  RealColumn get pieceGrams => real().nullable()();
  RealColumn get density => real().nullable()();
  TextColumn get source => text().withDefault(const Constant(''))();
  TextColumn get confidence => text()();
  BoolColumn get isCustom => boolean()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
}

@DataClassName('MealRow')
class Meals extends Table with SyncColumns {
  TextColumn get name => text()();
  DateTimeColumn get consumedAt => dateTime()();
  TextColumn get category => text()();
  TextColumn get portionSize => text()();
  TextColumn get preparationMethod => text().nullable()();
  TextColumn get photoPath => text().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get recipeId => text().nullable()();
  TextColumn get source => text()();

  /// JSON of the photo recognition, see `MealRecognition`.
  TextColumn get recognition => text().nullable()();
  BoolColumn get isDemo => boolean().withDefault(const Constant(false))();
}

@DataClassName('MealIngredientRow')
class MealIngredients extends Table with IngredientColumns, NutritionColumns {
  TextColumn get mealId => text().references(Meals, #id, onDelete: KeyAction.cascade)();
}

@DataClassName('SymptomTypeRow')
class SymptomTypes extends Table with SyncColumns {
  TextColumn get name => text()();
  BoolColumn get isCustom => boolean()();
  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();
  IntColumn get sortOrder => integer()();
}

@DataClassName('SymptomEntryRow')
class SymptomEntries extends Table with SyncColumns {
  TextColumn get typeId => text()();
  TextColumn get typeName => text()();
  // drift reads the check expression at build time; it never recurses.
  // ignore: recursive_getters
  IntColumn get intensity => integer().check(intensity.isBetweenValues(0, 10))();
  DateTimeColumn get startedAt => dateTime()();
  IntColumn get durationMinutes => integer().nullable()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get medication => text().withDefault(const Constant(''))();
  TextColumn get reliefAfterMedication => text().nullable()();
  IntColumn get stress => integer().nullable()();
  IntColumn get sleepQuality => integer().nullable()();
  TextColumn get activity => text().nullable()();
  TextColumn get position => text().nullable()();
  DateTimeColumn get lastMealAt => dateTime().nullable()();
  DateTimeColumn get bedtimeAt => dateTime().nullable()();
  RealColumn get sleepHours => real().nullable()();
  BoolColumn get isDemo => boolean().withDefault(const Constant(false))();
}

@DataClassName('RecipeRow')
class Recipes extends Table with SyncColumns {
  TextColumn get title => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get imagePath => text().nullable()();
  TextColumn get steps => text().withDefault(const Constant('[]'))();
  IntColumn get preparationMinutes => integer().nullable()();
  TextColumn get preparationMethod => text().nullable()();
  IntColumn get servings => integer()();
  TextColumn get category => text()();
  TextColumn get author => text().withDefault(const Constant(''))();
  RealColumn get rating => real().nullable()();
  IntColumn get likesCount => integer().withDefault(const Constant(0))();
  BoolColumn get isCustom => boolean()();
}

@DataClassName('RecipeIngredientRow')
class RecipeIngredients extends Table with IngredientColumns, NutritionColumns {
  TextColumn get recipeId => text().references(Recipes, #id, onDelete: KeyAction.cascade)();
}

@DataClassName('RecipeUserDataRow')
class RecipeUserDataTable extends Table {
  @override
  String get tableName => 'recipe_user_data';

  TextColumn get recipeId => text().references(Recipes, #id, onDelete: KeyAction.cascade)();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  BoolColumn get isLiked => boolean().withDefault(const Constant(false))();
  IntColumn get rating => integer().nullable()();
  TextColumn get note => text().withDefault(const Constant(''))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {recipeId};
}

@DataClassName('PlannedMealRow')
class PlannedMeals extends Table with SyncColumns {
  /// Calendar day `yyyy-MM-dd`, intentionally without a timezone.
  TextColumn get day => text()();
  TextColumn get category => text()();
  TextColumn get name => text()();
  TextColumn get recipeId => text().nullable()();
  RealColumn get servings => real()();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get consumedMealId => text().nullable()();
  BoolColumn get isDemo => boolean().withDefault(const Constant(false))();
}

@DataClassName('PlannedMealIngredientRow')
class PlannedMealIngredients extends Table with IngredientColumns, NutritionColumns {
  TextColumn get plannedMealId =>
      text().references(PlannedMeals, #id, onDelete: KeyAction.cascade)();
}

@DataClassName('ShoppingStateRow')
class ShoppingStates extends Table {
  TextColumn get weekStart => text()();
  TextColumn get itemKey => text()();
  TextColumn get name => text()();
  BoolColumn get isChecked => boolean()();
  BoolColumn get isCustom => boolean()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {weekStart, itemKey};
}

@DataClassName('ProfileRow')
class Profiles extends Table with SyncColumns {
  TextColumn get nickname => text().withDefault(const Constant(''))();
  IntColumn get age => integer().nullable()();
  RealColumn get heightCm => real().nullable()();
  RealColumn get weightKg => real().nullable()();
  TextColumn get dietaryPreferences => text().withDefault(const Constant('[]'))();
  TextColumn get allergens => text().withDefault(const Constant('[]'))();
  TextColumn get otherIntolerances => text().withDefault(const Constant(''))();
  TextColumn get triggerTraits => text().withDefault(const Constant('[]'))();
  TextColumn get triggerFoodIds => text().withDefault(const Constant('[]'))();
  TextColumn get preferredFoodIds => text().withDefault(const Constant('[]'))();
  TextColumn get goals => text().withDefault(const Constant('[]'))();
}

@DataClassName('SettingRow')
class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

@DataClassName('DismissedRecommendationRow')
class DismissedRecommendations extends Table {
  TextColumn get key => text()();
  DateTimeColumn get dismissedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {key};
}

