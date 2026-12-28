import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:sqlite3/sqlite3.dart' show Database;

import '../migrations/migrations.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Foods,
    Meals,
    MealIngredients,
    SymptomTypes,
    SymptomEntries,
    Recipes,
    RecipeIngredients,
    RecipeUserDataTable,
    PlannedMeals,
    PlannedMealIngredients,
    ShoppingStates,
    Profiles,
    Settings,
    DismissedRecommendations,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  AppDatabase.file(File file)
      : super(NativeDatabase.createInBackground(file, setup: _setup));

  /// Android may start the app again before the previous instance has let go
  /// of the file, so the new one waits instead of failing. Has to be static:
  /// it runs in another isolate.
  static void _setup(Database db) => db.execute('PRAGMA busy_timeout = 5000');

  AppDatabase.memory() : super(NativeDatabase.memory());

  @override
  int get schemaVersion => currentSchemaVersion;

  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await createIndexes(this);
        },
        onUpgrade: (m, from, to) => runMigrations(m, this, from, to),
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );

  /// Removes demo diary records only; reference foods and recipes stay.
  Future<void> deleteDemoData() => transaction(() async {
        await (delete(meals)..where((t) => t.isDemo)).go();
        await (delete(symptomEntries)..where((t) => t.isDemo)).go();
        await (delete(plannedMeals)..where((t) => t.isDemo)).go();
      });

  /// Hard-deletes every row, including soft-deleted ones.
  Future<void> wipe() async {
    await transaction(() async {
      for (final table in allTables.toList().reversed) {
        await delete(table).go();
      }
    });
    // Reclaims the pages so deleted health data does not linger in the file.
    await customStatement('VACUUM');
  }
}
