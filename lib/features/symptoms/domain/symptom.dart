import '../../../core/l10n/tr.dart';

/// Kind of symptom; built-in or defined by the user.
class SymptomType {
  const SymptomType({
    required this.id,
    required this.name,
    this.isCustom = true,
    this.isEnabled = true,
    this.sortOrder = 100,
  });

  final String id;
  final String name;
  final bool isCustom;

  /// Disabled types are hidden when logging but keep their history.
  final bool isEnabled;
  final int sortOrder;

  SymptomType copyWith({String? name, bool? isEnabled}) => SymptomType(
        id: id,
        name: name ?? this.name,
        isCustom: isCustom,
        isEnabled: isEnabled ?? this.isEnabled,
        sortOrder: sortOrder,
      );
}

enum MedicationRelief {
  none('Bez úľavy'),
  partial('Čiastočná úľava'),
  full('Úplná úľava');

  const MedicationRelief(this._label);

  final String _label;

  String get label => tr(_label);
}

enum ActivityLevel {
  none('Žiadna'),
  light('Ľahká'),
  moderate('Stredná'),
  intense('Intenzívna');

  const ActivityLevel(this._label);

  final String _label;

  String get label => tr(_label);
}

enum BodyPosition {
  sitting('Sedenie'),
  standing('Státie'),
  walking('Chôdza'),
  bending('Ohýbanie'),
  lying('Ležanie');

  const BodyPosition(this._label);

  final String _label;

  String get label => tr(_label);
}

/// Voluntary circumstances. Every field is optional.
class SymptomContext {
  const SymptomContext({
    this.stress,
    this.sleepQuality,
    this.activity,
    this.position,
    this.lastMealAt,
    this.bedtimeAt,
    this.sleepHours,
  });

  static const empty = SymptomContext();

  /// 1–5.
  final int? stress;

  /// 1–5.
  final int? sleepQuality;
  final ActivityLevel? activity;
  final BodyPosition? position;
  final DateTime? lastMealAt;
  final DateTime? bedtimeAt;
  final double? sleepHours;

  bool get isEmpty =>
      stress == null &&
      sleepQuality == null &&
      activity == null &&
      position == null &&
      lastMealAt == null &&
      bedtimeAt == null &&
      sleepHours == null;
}

class SymptomEntry {
  const SymptomEntry({
    required this.id,
    required this.typeId,
    required this.typeName,
    required this.intensity,
    required this.startedAt,
    required this.createdAt,
    required this.updatedAt,
    this.duration,
    this.notes = '',
    this.medication = '',
    this.reliefAfterMedication,
    this.context = SymptomContext.empty,
    this.isDemo = false,
  });

  final String id;
  final String typeId;

  /// Name at the time of logging, so history survives removing a custom type.
  final String typeName;

  /// 0–10.
  final int intensity;
  final DateTime startedAt;
  final Duration? duration;
  final String notes;
  final String medication;
  final MedicationRelief? reliefAfterMedication;
  final SymptomContext context;
  final bool isDemo;
  final DateTime createdAt;
  final DateTime updatedAt;
}

/// Wording for the 0–10 scale; deliberately calm.
String intensityLabel(int intensity) => tr(switch (intensity) {
      0 => 'Žiadne',
      <= 3 => 'Mierne',
      <= 6 => 'Stredné',
      <= 8 => 'Silné',
      _ => 'Veľmi silné',
    });
