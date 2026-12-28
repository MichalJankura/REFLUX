import 'package:drift/drift.dart';

import '../../../data/database/app_database.dart';
import '../../../data/database/mappers.dart';
import '../../../data/database/repository_support.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/nutrition.dart';
import '../domain/food.dart';
import '../domain/food_repository.dart';

class LocalFoodRepository implements FoodRepository {
  LocalFoodRepository(this._db);

  final AppDatabase _db;

  SimpleSelectStatement<$FoodsTable, FoodRow> get _active => _db.select(_db.foods)
    ..where((t) => t.deletedAt.isNull())
    ..orderBy([(t) => OrderingTerm(expression: t.name)]);

  @override
  Stream<List<Food>> watchAllFoods() =>
      _active.watch().map((rows) => rows.map(_toDomain).toList());

  @override
  Future<List<Food>> getAllFoods() async => (await _active.get()).map(_toDomain).toList();

  @override
  Future<Food?> getFoodById(String id) async {
    final row = await (_db.select(_db.foods)
          ..where((t) => t.id.equals(id) & t.deletedAt.isNull()))
        .getSingleOrNull();
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<void> saveFood(Food food) => saveFoods([food]);

  @override
  Future<void> saveFoods(List<Food> foods) => guardStorage(
        () => _db.batch(
          (b) => b.insertAllOnConflictUpdate(_db.foods, [for (final f in foods) FullRow(_toRow(f))]),
        ),
      );

  @override
  Future<void> setFavorite(String id, {required bool isFavorite}) => guardStorage(
        () => (_db.update(_db.foods)..where((t) => t.id.equals(id))).write(
          FoodsCompanion(
            isFavorite: Value(isFavorite),
            updatedAt: Value(DateTime.now().toUtc()),
          ),
        ),
      );

  @override
  Future<void> deleteFood(String id) => guardStorage(() async {
        final now = DateTime.now().toUtc();
        await (_db.update(_db.foods)..where((t) => t.id.equals(id)))
            .write(FoodsCompanion(deletedAt: Value(now), updatedAt: Value(now)));
      });

  Food _toDomain(FoodRow r) => Food(
        id: r.id,
        name: r.name,
        altNames: decodeStrings(r.altNames),
        category: enumByName(FoodCategory.values, r.category, FoodCategory.other),
        basis: enumByName(NutritionBasis.values, r.basis, NutritionBasis.per100g),
        nutrition: nutritionFrom(
          kcal: r.kcal,
          protein: r.protein,
          carbs: r.carbs,
          sugars: r.sugars,
          fat: r.fat,
          saturatedFat: r.saturatedFat,
          fiber: r.fiber,
          salt: r.salt,
          caffeine: r.caffeine,
        ),
        traits: decodeEnums(FoodTrait.values, r.traits),
        traitsKnown: r.traitsKnown,
        ph: r.ph,
        allergens: decodeEnums(Allergen.values, r.allergens),
        pieceGrams: r.pieceGrams,
        density: r.density,
        source: r.source,
        confidence: enumByName(DataConfidence.values, r.confidence, DataConfidence.user),
        isCustom: r.isCustom,
        isFavorite: r.isFavorite,
        createdAt: r.createdAt.toLocal(),
        updatedAt: r.updatedAt.toLocal(),
      );

  FoodRow _toRow(Food f) => FoodRow(
        id: f.id,
        name: f.name,
        altNames: encodeStrings(f.altNames),
        category: f.category.name,
        basis: f.basis.name,
        kcal: f.nutrition[Nutrient.kcal],
        protein: f.nutrition[Nutrient.protein],
        carbs: f.nutrition[Nutrient.carbs],
        sugars: f.nutrition[Nutrient.sugars],
        fat: f.nutrition[Nutrient.fat],
        saturatedFat: f.nutrition[Nutrient.saturatedFat],
        fiber: f.nutrition[Nutrient.fiber],
        salt: f.nutrition[Nutrient.salt],
        caffeine: f.nutrition[Nutrient.caffeine],
        traits: encodeEnums(f.traits),
        traitsKnown: f.traitsKnown,
        ph: f.ph,
        allergens: encodeEnums(f.allergens),
        pieceGrams: f.pieceGrams,
        density: f.density,
        source: f.source,
        confidence: f.confidence.name,
        isCustom: f.isCustom,
        isFavorite: f.isFavorite,
        createdAt: f.createdAt.toUtc(),
        updatedAt: f.updatedAt.toUtc(),
      );
}
