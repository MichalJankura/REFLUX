import 'package:drift/drift.dart';

import '../../../data/database/app_database.dart';
import '../../../data/database/mappers.dart';
import '../../../data/database/repository_support.dart';
import '../../../shared/models/food_enums.dart';
import '../domain/profile_repository.dart';
import '../domain/user_profile.dart';

class LocalProfileRepository implements ProfileRepository {
  LocalProfileRepository(this._db);

  final AppDatabase _db;

  SimpleSelectStatement<$ProfilesTable, ProfileRow> get _query => _db.select(_db.profiles)
    ..where((t) => t.deletedAt.isNull())
    ..orderBy([(t) => OrderingTerm(expression: t.createdAt)])
    ..limit(1);

  @override
  Stream<UserProfile?> watchProfile() =>
      _query.watchSingleOrNull().map((r) => r == null ? null : _toDomain(r));

  @override
  Future<UserProfile?> getProfile() async {
    final row = await _query.getSingleOrNull();
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<void> saveProfile(UserProfile p) => guardStorage(
        () => _db.into(_db.profiles).insertOnConflictUpdate(
              FullRow(ProfileRow(
                id: p.id,
                nickname: p.nickname,
                age: p.age,
                heightCm: p.heightCm,
                weightKg: p.weightKg,
                dietaryPreferences: encodeStrings(p.dietaryPreferences),
                allergens: encodeEnums(p.allergens),
                otherIntolerances: p.otherIntolerances,
                triggerTraits: encodeEnums(p.triggerTraits),
                triggerFoodIds: encodeStrings(p.triggerFoodIds),
                preferredFoodIds: encodeStrings(p.preferredFoodIds),
                goals: encodeStrings(p.goals),
                createdAt: p.createdAt.toUtc(),
                updatedAt: p.updatedAt.toUtc(),
              )),
            ),
      );

  UserProfile _toDomain(ProfileRow r) => UserProfile(
        id: r.id,
        nickname: r.nickname,
        age: r.age,
        heightCm: r.heightCm,
        weightKg: r.weightKg,
        dietaryPreferences: decodeStrings(r.dietaryPreferences).toSet(),
        allergens: decodeEnums(Allergen.values, r.allergens),
        otherIntolerances: r.otherIntolerances,
        triggerTraits: decodeEnums(FoodTrait.values, r.triggerTraits),
        triggerFoodIds: decodeStrings(r.triggerFoodIds).toSet(),
        preferredFoodIds: decodeStrings(r.preferredFoodIds).toSet(),
        goals: decodeStrings(r.goals).toSet(),
        createdAt: r.createdAt.toLocal(),
        updatedAt: r.updatedAt.toLocal(),
      );
}
