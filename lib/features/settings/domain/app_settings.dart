import '../../../core/l10n/tr.dart';

enum AppThemeMode {
  system('Podľa systému'),
  light('Svetlý'),
  dark('Tmavý');

  const AppThemeMode(this._label);

  final String _label;

  String get label => tr(_label);
}

enum ReminderKind {
  meal('Zaznamenať jedlo', 'Čo si dnes jedla? Pridaj záznam do denníka.', 12, 30),
  symptoms('Zaznamenať symptómy', 'Ako sa cítiš? Zaznamenaj aj deň bez ťažkostí.', 15, 0),
  plannedMeal('Plánované jedlo', 'Pripomenie jedlo z jedálnička v obvyklom čase.', 0, 0),
  diary('Doplniť denník', 'Skontroluj, či v dnešnom denníku nič nechýba.', 20, 0),
  dailySummary('Denný súhrn', 'Pozri si prehľad dnešného dňa.', 21, 0),
  weeklySummary('Týždenný prehľad', 'Pozri si, ako prebehol tvoj týždeň.', 18, 0);

  const ReminderKind(this._title, this._body, this.defaultHour, this.defaultMinute);

  final String _title;
  final String _body;
  final int defaultHour;
  final int defaultMinute;

  String get title => tr(_title);
  String get body => tr(_body);

  /// Planned meals use the hour of their slot instead of a fixed time.
  bool get hasTime => this != plannedMeal;
}

class ReminderSetting {
  const ReminderSetting({required this.enabled, required this.hour, required this.minute});

  factory ReminderSetting.initial(ReminderKind kind) =>
      ReminderSetting(enabled: false, hour: kind.defaultHour, minute: kind.defaultMinute);

  final bool enabled;
  final int hour;
  final int minute;

  ReminderSetting copyWith({bool? enabled, int? hour, int? minute}) => ReminderSetting(
        enabled: enabled ?? this.enabled,
        hour: hour ?? this.hour,
        minute: minute ?? this.minute,
      );
}

class AppSettings {
  const AppSettings({
    this.themeMode = AppThemeMode.system,
    this.language = AppLanguage.slovak,
    this.onboardingDone = false,
    this.reminders = const {},
    this.symptomWindowHours = 4,
  });

  final AppThemeMode themeMode;
  final AppLanguage language;
  final bool onboardingDone;
  final Map<ReminderKind, ReminderSetting> reminders;

  /// How long after a meal a symptom is still paired with it.
  final int symptomWindowHours;

  ReminderSetting reminder(ReminderKind kind) =>
      reminders[kind] ?? ReminderSetting.initial(kind);

  AppSettings copyWith({
    AppThemeMode? themeMode,
    AppLanguage? language,
    bool? onboardingDone,
    Map<ReminderKind, ReminderSetting>? reminders,
    int? symptomWindowHours,
  }) =>
      AppSettings(
        themeMode: themeMode ?? this.themeMode,
        language: language ?? this.language,
        onboardingDone: onboardingDone ?? this.onboardingDone,
        reminders: reminders ?? this.reminders,
        symptomWindowHours: symptomWindowHours ?? this.symptomWindowHours,
      );
}
