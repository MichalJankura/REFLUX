import '../../../shared/models/food_enums.dart';

/// The single local user. Everything except [id] is optional.
class UserProfile {
  const UserProfile({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.nickname = '',
    this.age,
    this.heightCm,
    this.weightKg,
    this.dietaryPreferences = const {},
    this.allergens = const {},
    this.otherIntolerances = '',
    this.triggerTraits = const {},
    this.triggerFoodIds = const {},
    this.preferredFoodIds = const {},
    this.goals = const {},
  });

  final String id;
  final String nickname;
  final int? age;
  final double? heightCm;
  final double? weightKg;
  final Set<String> dietaryPreferences;
  final Set<Allergen> allergens;
  final String otherIntolerances;

  /// Triggers the user reported herself, as opposed to patterns in the data.
  final Set<FoodTrait> triggerTraits;
  final Set<String> triggerFoodIds;
  final Set<String> preferredFoodIds;
  final Set<String> goals;
  final DateTime createdAt;
  final DateTime updatedAt;

  static const dietaryOptions = [
    'Vegetariánska strava',
    'Vegánska strava',
    'Bez lepku',
    'Bez laktózy',
    'Menej tuku',
    'Menšie porcie',
  ];

  static const goalOptions = [
    'Spoznať svoje spúšťače',
    'Sledovať vývoj ťažkostí',
    'Pripraviť podklady pre lekára',
    'Jesť pravidelnejšie',
    'Večerať skôr',
  ];

  UserProfile copyWith({
    String? nickname,
    int? Function()? age,
    double? Function()? heightCm,
    double? Function()? weightKg,
    Set<String>? dietaryPreferences,
    Set<Allergen>? allergens,
    String? otherIntolerances,
    Set<FoodTrait>? triggerTraits,
    Set<String>? triggerFoodIds,
    Set<String>? preferredFoodIds,
    Set<String>? goals,
    DateTime? updatedAt,
  }) =>
      UserProfile(
        id: id,
        nickname: nickname ?? this.nickname,
        age: age == null ? this.age : age(),
        heightCm: heightCm == null ? this.heightCm : heightCm(),
        weightKg: weightKg == null ? this.weightKg : weightKg(),
        dietaryPreferences: dietaryPreferences ?? this.dietaryPreferences,
        allergens: allergens ?? this.allergens,
        otherIntolerances: otherIntolerances ?? this.otherIntolerances,
        triggerTraits: triggerTraits ?? this.triggerTraits,
        triggerFoodIds: triggerFoodIds ?? this.triggerFoodIds,
        preferredFoodIds: preferredFoodIds ?? this.preferredFoodIds,
        goals: goals ?? this.goals,
        createdAt: createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}
