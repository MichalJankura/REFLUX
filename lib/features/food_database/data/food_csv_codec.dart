import '../../../core/errors/app_exception.dart';
import '../../../core/utils/csv.dart';
import '../../../core/utils/ids.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/nutrition.dart';
import '../domain/food.dart';

class FoodCsvResult {
  const FoodCsvResult(this.foods, this.errors);

  final List<Food> foods;

  /// Human-readable reason for every skipped row.
  final List<String> errors;
}

/// Reads the food table format shared by the bundled data and user imports.
///
/// Semicolon separated with a header row. Blank cells mean "unknown".
abstract final class FoodCsvCodec {
  static const _nutrients = {
    'kcal': Nutrient.kcal,
    'protein': Nutrient.protein,
    'carbs': Nutrient.carbs,
    'sugars': Nutrient.sugars,
    'fat': Nutrient.fat,
    'saturated_fat': Nutrient.saturatedFat,
    'fiber': Nutrient.fiber,
    'salt': Nutrient.salt,
    'caffeine_mg': Nutrient.caffeine,
  };

  static FoodCsvResult decode(
    String content, {
    required bool isCustom,
    required String source,
    required DataConfidence confidence,
    DateTime? now,
  }) {
    final rows = decodeCsv(content);
    if (rows.isEmpty) throw const ValidationException('Súbor je prázdny.');
    final header = {for (final (i, name) in rows.first.indexed) name.trim(): i};
    if (!header.containsKey('name')) {
      throw const ValidationException('V súbore chýba stĺpec „name“.');
    }

    final timestamp = now ?? DateTime.now();
    final foods = <Food>[];
    final errors = <String>[];
    for (final (index, row) in rows.skip(1).indexed) {
      String cell(String column) {
        final i = header[column];
        return i == null || i >= row.length ? '' : row[i].trim();
      }

      final line = index + 2;
      final name = cell('name');
      if (name.isEmpty) {
        errors.add('Riadok $line: chýba názov.');
        continue;
      }
      double? number(String column) {
        final raw = cell(column);
        if (raw.isEmpty) return null;
        final value = double.tryParse(raw.replaceAll(',', '.'));
        if (value == null || !value.isFinite || value < 0) {
          throw FormatException('stĺpec „$column“ má neplatnú hodnotu');
        }
        return value;
      }

      try {
        final nutrition = <Nutrient, double>{};
        for (final MapEntry(:key, value: nutrient) in _nutrients.entries) {
          final value = number(key);
          if (value != null) nutrition[nutrient] = value;
        }
        final traits = _enums(FoodTrait.values, cell('traits'));
        foods.add(Food(
          id: isCustom ? newId() : seedFoodId(cell('key')),
          name: name,
          altNames: _list(cell('alt_names')),
          category: enumByName(FoodCategory.values, cell('category'), FoodCategory.other),
          basis: cell('basis') == '100ml' ? NutritionBasis.per100ml : NutritionBasis.per100g,
          nutrition: Nutrition(nutrition),
          traits: traits,
          // In imports a blank cell means the author did not say.
          traitsKnown: !isCustom || traits.isNotEmpty,
          ph: number('ph'),
          allergens: _enums(Allergen.values, cell('allergens')),
          pieceGrams: _positive(number('piece_g')),
          density: _positive(number('density')),
          source: source,
          confidence: confidence,
          isCustom: isCustom,
          createdAt: timestamp,
          updatedAt: timestamp,
        ));
      } on FormatException catch (e) {
        errors.add('Riadok $line ($name): ${e.message}.');
      }
    }
    return FoodCsvResult(foods, errors);
  }

  static double? _positive(double? value) => value == null || value <= 0 ? null : value;

  static List<String> _list(String cell) =>
      [for (final part in cell.split(',')) if (part.trim().isNotEmpty) part.trim()];

  static Set<T> _enums<T extends Enum>(List<T> all, String cell) =>
      {for (final name in _list(cell)) ?enumByNameOrNull(all, name)};
}
