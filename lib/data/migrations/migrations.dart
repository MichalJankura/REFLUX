import 'package:drift/drift.dart';

/// Bump when the schema changes and add a step to [migrationSteps].
///
/// 1 – initial tables
/// 2 – indexes for the diary, analytics and planner queries
const currentSchemaVersion = 2;

typedef MigrationStep = Future<void> Function(Migrator m, GeneratedDatabase db);

/// Step `n` upgrades the database from version `n - 1` to `n`.
final Map<int, MigrationStep> migrationSteps = {
  2: (m, db) => createIndexes(db),
};

const _indexes = {
  'idx_meals_consumed_at': 'meals (consumed_at)',
  'idx_meal_ingredients_meal': 'meal_ingredients (meal_id)',
  'idx_meal_ingredients_food': 'meal_ingredients (food_id)',
  'idx_symptoms_started_at': 'symptom_entries (started_at)',
  'idx_recipe_ingredients_recipe': 'recipe_ingredients (recipe_id)',
  'idx_planned_meals_day': 'planned_meals (day)',
  'idx_planned_ingredients_meal': 'planned_meal_ingredients (planned_meal_id)',
};

Future<void> createIndexes(GeneratedDatabase db) async {
  for (final MapEntry(:key, :value) in _indexes.entries) {
    await db.customStatement('CREATE INDEX IF NOT EXISTS $key ON $value');
  }
}

Future<void> runMigrations(Migrator m, GeneratedDatabase db, int from, int to) async {
  for (var version = from + 1; version <= to; version++) {
    final step = migrationSteps[version];
    if (step == null) {
      throw StateError('Missing migration step to schema version $version');
    }
    await step(m, db);
  }
}
