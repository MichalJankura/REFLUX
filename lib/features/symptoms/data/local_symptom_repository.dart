import 'package:drift/drift.dart';

import '../../../data/database/app_database.dart';
import '../../../data/database/repository_support.dart';
import '../../../shared/models/food_enums.dart';
import '../domain/symptom.dart';
import '../domain/symptom_repository.dart';

class LocalSymptomRepository implements SymptomRepository {
  LocalSymptomRepository(this._db);

  final AppDatabase _db;

  SimpleSelectStatement<$SymptomEntriesTable, SymptomEntryRow> get _entries =>
      _db.select(_db.symptomEntries)
        ..where((t) => t.deletedAt.isNull())
        ..orderBy([(t) => OrderingTerm.desc(t.startedAt)]);

  SimpleSelectStatement<$SymptomTypesTable, SymptomTypeRow> get _types =>
      _db.select(_db.symptomTypes)
        ..where((t) => t.deletedAt.isNull())
        ..orderBy([
          (t) => OrderingTerm(expression: t.sortOrder),
          (t) => OrderingTerm(expression: t.name),
        ]);

  @override
  Stream<List<SymptomEntry>> watchEntries() =>
      _entries.watch().map((rows) => rows.map(_entryToDomain).toList());

  @override
  Future<List<SymptomEntry>> getEntries() async =>
      (await _entries.get()).map(_entryToDomain).toList();

  @override
  Future<void> saveEntry(SymptomEntry entry) => saveEntries([entry]);

  @override
  Future<void> saveEntries(List<SymptomEntry> entries) => guardStorage(
        () => _db.batch(
          (b) => b.insertAllOnConflictUpdate(
            _db.symptomEntries,
            [for (final e in entries) FullRow(_entryToRow(e))],
          ),
        ),
      );

  @override
  Future<void> deleteEntry(String id) => guardStorage(() async {
        final now = DateTime.now().toUtc();
        await (_db.update(_db.symptomEntries)..where((t) => t.id.equals(id)))
            .write(SymptomEntriesCompanion(deletedAt: Value(now), updatedAt: Value(now)));
      });

  @override
  Stream<List<SymptomType>> watchTypes() =>
      _types.watch().map((rows) => rows.map(_typeToDomain).toList());

  @override
  Future<List<SymptomType>> getTypes() async =>
      (await _types.get()).map(_typeToDomain).toList();

  @override
  Future<void> saveType(SymptomType type) => guardStorage(() async {
        final now = DateTime.now().toUtc();
        await _db.into(_db.symptomTypes).insert(
              SymptomTypesCompanion.insert(
                id: type.id,
                createdAt: now,
                updatedAt: now,
                name: type.name,
                isCustom: type.isCustom,
                isEnabled: Value(type.isEnabled),
                sortOrder: type.sortOrder,
              ),
              onConflict: DoUpdate((_) => SymptomTypesCompanion(
                    name: Value(type.name),
                    isEnabled: Value(type.isEnabled),
                    sortOrder: Value(type.sortOrder),
                    updatedAt: Value(now),
                    deletedAt: const Value(null),
                  )),
            );
      });

  @override
  Future<void> deleteType(String id) => guardStorage(() async {
        final now = DateTime.now().toUtc();
        await (_db.update(_db.symptomTypes)..where((t) => t.id.equals(id)))
            .write(SymptomTypesCompanion(deletedAt: Value(now), updatedAt: Value(now)));
      });

  @override
  Future<void> addMissingTypes(List<SymptomType> types) => guardStorage(() {
        final now = DateTime.now().toUtc();
        return _db.batch(
          (b) => b.insertAll(
            _db.symptomTypes,
            [
              for (final t in types)
                SymptomTypesCompanion.insert(
                  id: t.id,
                  createdAt: now,
                  updatedAt: now,
                  name: t.name,
                  isCustom: t.isCustom,
                  isEnabled: Value(t.isEnabled),
                  sortOrder: t.sortOrder,
                ),
            ],
            mode: InsertMode.insertOrIgnore,
          ),
        );
      });

  SymptomType _typeToDomain(SymptomTypeRow r) => SymptomType(
        id: r.id,
        name: r.name,
        isCustom: r.isCustom,
        isEnabled: r.isEnabled,
        sortOrder: r.sortOrder,
      );

  SymptomEntry _entryToDomain(SymptomEntryRow r) => SymptomEntry(
        id: r.id,
        typeId: r.typeId,
        typeName: r.typeName,
        intensity: r.intensity,
        startedAt: r.startedAt.toLocal(),
        duration: r.durationMinutes == null ? null : Duration(minutes: r.durationMinutes!),
        notes: r.notes,
        medication: r.medication,
        reliefAfterMedication:
            enumByNameOrNull(MedicationRelief.values, r.reliefAfterMedication),
        context: SymptomContext(
          stress: r.stress,
          sleepQuality: r.sleepQuality,
          activity: enumByNameOrNull(ActivityLevel.values, r.activity),
          position: enumByNameOrNull(BodyPosition.values, r.position),
          lastMealAt: r.lastMealAt?.toLocal(),
          bedtimeAt: r.bedtimeAt?.toLocal(),
          sleepHours: r.sleepHours,
        ),
        isDemo: r.isDemo,
        createdAt: r.createdAt.toLocal(),
        updatedAt: r.updatedAt.toLocal(),
      );

  SymptomEntryRow _entryToRow(SymptomEntry e) => SymptomEntryRow(
        id: e.id,
        typeId: e.typeId,
        typeName: e.typeName,
        intensity: e.intensity,
        startedAt: e.startedAt.toUtc(),
        durationMinutes: e.duration?.inMinutes,
        notes: e.notes,
        medication: e.medication,
        reliefAfterMedication: e.reliefAfterMedication?.name,
        stress: e.context.stress,
        sleepQuality: e.context.sleepQuality,
        activity: e.context.activity?.name,
        position: e.context.position?.name,
        lastMealAt: e.context.lastMealAt?.toUtc(),
        bedtimeAt: e.context.bedtimeAt?.toUtc(),
        sleepHours: e.context.sleepHours,
        isDemo: e.isDemo,
        createdAt: e.createdAt.toUtc(),
        updatedAt: e.updatedAt.toUtc(),
      );
}
