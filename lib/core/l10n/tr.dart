/// Minimal gettext-style localisation.
///
/// Slovak is the source language, so the Slovak text itself is the lookup key.
/// Adding a language means shipping a catalogue (`{ 'Uložiť': 'Save' }`) and
/// registering it in [AppLanguage]; no widget has to change.
library;

/// Languages the app can currently be displayed in.
enum AppLanguage {
  slovak('sk', 'Slovenčina');

  const AppLanguage(this.code, this.label);

  final String code;
  final String label;

  static AppLanguage fromCode(String? code) =>
      values.firstWhere((l) => l.code == code, orElse: () => slovak);
}

/// Holds the active translation catalogue.
abstract final class Translations {
  static Map<String, String> _catalogue = const {};

  static void load(Map<String, String> catalogue) => _catalogue = catalogue;

  static void reset() => _catalogue = const {};

  static String lookup(String source) => _catalogue[source] ?? source;
}

/// Translates [source] and fills `{name}` placeholders from [args].
String tr(String source, [Map<String, Object?> args = const {}]) {
  var text = Translations.lookup(source);
  for (final MapEntry(:key, :value) in args.entries) {
    text = text.replaceAll('{$key}', '$value');
  }
  return text;
}

/// Slovak plural: 1 jedlo, 2–4 jedlá, 0/5+ jedál.
String plural(num count, String one, String few, String many) {
  final form = switch (count) {
    1 => one,
    2 || 3 || 4 => few,
    _ => count == count.roundToDouble() ? many : few,
  };
  return '${count == count.roundToDouble() ? count.toInt() : count} ${tr(form)}';
}
