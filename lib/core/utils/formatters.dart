import 'package:intl/intl.dart';

import '../extensions/date_time_x.dart';
import '../l10n/tr.dart';

/// Central formatting so numbers and dates look the same everywhere.
abstract final class Fmt {
  static const locale = 'sk';

  static final _int = NumberFormat('#,##0', locale);
  static final _dec1 = NumberFormat('#,##0.#', locale);
  static final _dec2 = NumberFormat('#,##0.##', locale);

  static String number(num? value, {int decimals = 1}) {
    if (value == null) return '–';
    return switch (decimals) {
      0 => _int.format(value),
      1 => _dec1.format(value),
      _ => _dec2.format(value),
    };
  }

  static String percent(double share) => '${(share * 100).round()} %';

  static String signed(num value, {int decimals = 1}) =>
      value > 0 ? '+${number(value, decimals: decimals)}' : number(value, decimals: decimals);

  static String time(DateTime d) => DateFormat.Hm(locale).format(d);

  static String dayMonth(DateTime d) => DateFormat('d. M.', locale).format(d);

  static String date(DateTime d) => DateFormat('d. M. yyyy', locale).format(d);

  static String dateTime(DateTime d) => '${relativeDay(d)}, ${time(d)}';

  static String fullDate(DateTime d) =>
      capitalize(DateFormat('EEEE d. MMMM', locale).format(d));

  static String weekday(DateTime d) => capitalize(DateFormat('EEEE', locale).format(d));

  static String weekdayShort(DateTime d) =>
      const ['Po', 'Ut', 'St', 'Št', 'Pi', 'So', 'Ne'][d.weekday - 1];

  static String month(DateTime d) => capitalize(DateFormat('LLLL yyyy', locale).format(d));

  static String monthShort(DateTime d) => DateFormat('M/yy', locale).format(d);

  static String relativeDay(DateTime d) {
    final diff = DateTime.now().daysUntil(d);
    return switch (diff) {
      0 => tr('Dnes'),
      -1 => tr('Včera'),
      1 => tr('Zajtra'),
      _ => d.year == DateTime.now().year ? '${weekdayShort(d)} ${dayMonth(d)}' : date(d),
    };
  }

  static String duration(Duration d) {
    final minutes = d.inMinutes;
    if (minutes < 60) return '$minutes min';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    return m == 0 ? '$h h' : '$h h $m min';
  }

  static String capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

/// Parses "1,5" as well as "1.5". Returns null for anything invalid.
double? parseDecimal(String input) {
  final cleaned = input.replaceAll(RegExp(r'\s'), '').replaceAll(',', '.');
  if (cleaned.isEmpty) return null;
  final value = double.tryParse(cleaned);
  return value == null || value.isNaN || value.isInfinite ? null : value;
}
