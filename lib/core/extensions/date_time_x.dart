/// Calendar helpers. They go through the [DateTime] constructor instead of
/// adding 24-hour durations, so they stay correct across DST changes.
extension DateTimeX on DateTime {
  DateTime get startOfDay => DateTime(year, month, day);

  DateTime addDays(int days) =>
      DateTime(year, month, day + days, hour, minute, second);

  DateTime get startOfWeek => DateTime(year, month, day - (weekday - 1));

  DateTime get startOfMonth => DateTime(year, month);

  bool isSameDay(DateTime other) =>
      year == other.year && month == other.month && day == other.day;

  bool get isToday => isSameDay(DateTime.now());

  /// Whole calendar days from this day to [other].
  int daysUntil(DateTime other) => DateTime.utc(other.year, other.month, other.day)
      .difference(DateTime.utc(year, month, day))
      .inDays;

  /// `2026-03-09`, used as a timezone-free day key.
  String get dayKey =>
      '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';
}

DateTime dayFromKey(String key) {
  final parts = key.split('-').map(int.parse).toList();
  return DateTime(parts[0], parts[1], parts[2]);
}
