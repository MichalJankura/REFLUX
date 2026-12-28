import 'symptom.dart';

abstract class SymptomRepository {
  /// Newest first.
  Stream<List<SymptomEntry>> watchEntries();
  Future<List<SymptomEntry>> getEntries();
  Future<void> saveEntry(SymptomEntry entry);
  Future<void> saveEntries(List<SymptomEntry> entries);
  Future<void> deleteEntry(String id);

  Stream<List<SymptomType>> watchTypes();
  Future<List<SymptomType>> getTypes();
  Future<void> saveType(SymptomType type);
  Future<void> deleteType(String id);

  /// Adds types that were never stored. Edited, disabled and deleted ones are
  /// left alone.
  Future<void> addMissingTypes(List<SymptomType> types);
}
