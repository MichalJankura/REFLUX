import '../../core/l10n/tr.dart';

/// Parses an enum stored by name, tolerating values from newer app versions.
T enumByName<T extends Enum>(List<T> values, String? name, T fallback) {
  for (final value in values) {
    if (value.name == name) return value;
  }
  return fallback;
}

T? enumByNameOrNull<T extends Enum>(List<T> values, String? name) {
  for (final value in values) {
    if (value.name == name) return value;
  }
  return null;
}

/// Properties of a food that some people with reflux report as relevant.
enum FoodTrait {
  acidic('Kyslé', 'kyslých zložiek'),
  spicy('Pikantné', 'pikantných zložiek'),
  caffeine('Kofeín', 'kofeínu'),
  alcohol('Alkohol', 'alkoholu'),
  carbonated('Sýtené', 'sýtených nápojov'),
  chocolate('Čokoláda', 'čokolády a kakaa'),
  mint('Mäta', 'mäty'),
  onion('Cibuľa', 'cibule'),
  garlic('Cesnak', 'cesnaku');

  const FoodTrait(this._label, this._genitive);

  final String _label;
  final String _genitive;

  String get label => tr(_label);

  /// Used in sentences such as "bez {genitive}".
  String get genitive => tr(_genitive);
}

enum Allergen {
  gluten('Lepok'),
  milk('Mlieko a laktóza'),
  eggs('Vajcia'),
  fish('Ryby'),
  crustaceans('Kôrovce'),
  molluscs('Mäkkýše'),
  peanuts('Arašidy'),
  nuts('Orechy'),
  soy('Sója'),
  sesame('Sezam'),
  celery('Zeler'),
  mustard('Horčica'),
  sulphites('Siričitany'),
  lupin('Vlčí bôb');

  const Allergen(this._label);

  final String _label;

  String get label => tr(_label);
}

enum MeasureUnit {
  gram('g'),
  kilogram('kg'),
  milliliter('ml'),
  liter('l'),
  piece('ks');

  const MeasureUnit(this.label);

  final String label;

  static MeasureUnit? parse(String text) =>
      values.where((u) => u.label == text.trim()).firstOrNull;
}

enum PreparationMethod {
  raw('Surové'),
  boiled('Varené'),
  steamed('Na pare'),
  stewed('Dusené'),
  baked('Pečené'),
  grilled('Grilované'),
  fried('Vyprážané'),
  other('Iné');

  const PreparationMethod(this._label);

  final String _label;

  String get label => tr(_label);
}

enum MealCategory {
  breakfast('Raňajky', 8),
  morningSnack('Desiata', 10),
  lunch('Obed', 12),
  afternoonSnack('Olovrant', 15),
  dinner('Večera', 18),
  other('Iné', 20);

  const MealCategory(this._label, this.defaultHour);

  final String _label;
  final int defaultHour;

  String get label => tr(_label);

  /// Slots available in the weekly planner.
  static const planner = [breakfast, morningSnack, lunch, afternoonSnack, dinner];

  static MealCategory forTime(DateTime time) => switch (time.hour) {
        >= 5 && < 10 => breakfast,
        10 => morningSnack,
        >= 11 && < 14 => lunch,
        >= 14 && < 17 => afternoonSnack,
        >= 17 && < 22 => dinner,
        _ => other,
      };
}
