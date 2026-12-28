import '../../../core/l10n/tr.dart';
import '../../../data/database/app_database.dart';
import '../../../data/database/repository_support.dart';
import '../../../shared/models/food_enums.dart';
import '../domain/app_settings.dart';
import '../domain/settings_repository.dart';

/// Settings as key/value rows, so new options need no migration.
class LocalSettingsRepository implements SettingsRepository {
  LocalSettingsRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<AppSettings> watchSettings() => _db.select(_db.settings).watch().map(_decode);

  @override
  Future<AppSettings> getSettings() async => _decode(await _db.select(_db.settings).get());

  @override
  Future<void> saveSettings(AppSettings s) => guardStorage(() {
        final values = {
          'themeMode': s.themeMode.name,
          'language': s.language.code,
          'onboardingDone': '${s.onboardingDone}',
          'symptomWindowHours': '${s.symptomWindowHours}',
          for (final MapEntry(key: kind, value: r) in s.reminders.entries)
            'reminder.${kind.name}': '${r.enabled ? 1 : 0};${r.hour};${r.minute}',
        };
        return _db.batch(
          (b) => b.insertAllOnConflictUpdate(_db.settings, [
            for (final e in values.entries) SettingRow(key: e.key, value: e.value),
          ]),
        );
      });

  AppSettings _decode(List<SettingRow> rows) {
    final map = {for (final r in rows) r.key: r.value};
    return AppSettings(
      themeMode: enumByName(AppThemeMode.values, map['themeMode'], AppThemeMode.system),
      language: AppLanguage.fromCode(map['language']),
      onboardingDone: map['onboardingDone'] == 'true',
      symptomWindowHours: int.tryParse(map['symptomWindowHours'] ?? '') ?? 4,
      reminders: {
        for (final kind in ReminderKind.values)
          kind: ?_decodeReminder(map['reminder.${kind.name}']),
      },
    );
  }

  ReminderSetting? _decodeReminder(String? raw) {
    final parts = raw?.split(';').map(int.tryParse).toList();
    if (parts == null || parts.length != 3 || parts.contains(null)) return null;
    return ReminderSetting(
      enabled: parts[0] == 1,
      hour: parts[1]!.clamp(0, 23),
      minute: parts[2]!.clamp(0, 59),
    );
  }
}
