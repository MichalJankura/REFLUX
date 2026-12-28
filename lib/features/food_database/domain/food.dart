import '../../../core/l10n/tr.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/nutrition.dart';

enum FoodCategory {
  fruit('Ovocie'),
  vegetable('Zelenina'),
  meat('Mäso'),
  fish('Ryby'),
  dairy('Mliečne výrobky'),
  grain('Obilniny a prílohy'),
  bakery('Pečivo'),
  legume('Strukoviny'),
  nuts('Orechy a semená'),
  drink('Nápoje'),
  spice('Koreniny a bylinky'),
  sauce('Omáčky a tuky'),
  sweet('Sladkosti'),
  prepared('Polotovary'),
  other('Ostatné');

  const FoodCategory(this._label);

  final String _label;

  String get label => tr(_label);
}

/// What the nutrition values refer to.
enum NutritionBasis {
  per100g('na 100 g'),
  per100ml('na 100 ml');

  const NutritionBasis(this._label);

  final String _label;

  String get label => tr(_label);
}

enum DataConfidence {
  demo('Demonštračné údaje'),
  user('Zadané používateľkou'),
  verified('Overený zdroj');

  const DataConfidence(this._label);

  final String _label;

  String get label => tr(_label);
}

class Food {
  const Food({
    required this.id,
    required this.name,
    required this.category,
    required this.createdAt,
    required this.updatedAt,
    this.altNames = const [],
    this.basis = NutritionBasis.per100g,
    this.nutrition = Nutrition.unknown,
    this.traits = const {},
    this.traitsKnown = false,
    this.ph,
    this.allergens = const {},
    this.pieceGrams,
    this.density,
    this.source = '',
    this.confidence = DataConfidence.user,
    this.isCustom = true,
    this.isFavorite = false,
  });

  final String id;
  final String name;
  final List<String> altNames;
  final FoodCategory category;
  final NutritionBasis basis;

  /// Values per 100 g or 100 ml, see [basis].
  final Nutrition nutrition;
  final Set<FoodTrait> traits;
  final bool traitsKnown;
  final double? ph;
  final Set<Allergen> allergens;

  /// Weight (or volume) of one piece, needed for the "ks" unit.
  final double? pieceGrams;

  /// Grams per millilitre, needed to convert between mass and volume.
  final double? density;
  final String source;
  final DataConfidence confidence;
  final bool isCustom;
  final bool isFavorite;
  final DateTime createdAt;
  final DateTime updatedAt;

  Food copyWith({bool? isFavorite, DateTime? updatedAt}) => Food(
        id: id,
        name: name,
        altNames: altNames,
        category: category,
        basis: basis,
        nutrition: nutrition,
        traits: traits,
        traitsKnown: traitsKnown,
        ph: ph,
        allergens: allergens,
        pieceGrams: pieceGrams,
        density: density,
        source: source,
        confidence: confidence,
        isCustom: isCustom,
        isFavorite: isFavorite ?? this.isFavorite,
        createdAt: createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}
