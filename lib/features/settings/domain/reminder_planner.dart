import '../../../core/extensions/date_time_x.dart';
import '../../../core/l10n/tr.dart';
import '../../meal_planner/domain/planned_meal.dart';
import 'app_settings.dart';

class ScheduledReminder {
  const ScheduledReminder({
    required this.id,
    required this.kind,
    required this.at,
    required this.title,
    required this.body,
  });

  final int id;
  final ReminderKind kind;
  final DateTime at;
  final String title;
  final String body;
}

/// Decides which reminders fire and when, independent of any platform API.
abstract final class ReminderPlanner {
  /// Planned meals are announced this long before their usual time.
  static const plannedMealLead = Duration(minutes: 30);
  static const _plannedMealBaseId = 1000;

  /// Next occurrence of every enabled repeating reminder.
  static List<ScheduledReminder> repeating(AppSettings settings, DateTime now) => [
        for (final kind in ReminderKind.values)
          if (kind.hasTime && settings.reminder(kind).enabled)
            ScheduledReminder(
              id: kind.index + 1,
              kind: kind,
              at: _next(kind, settings.reminder(kind), now),
              title: kind.title,
              body: kind.body,
            ),
      ];

  static DateTime _next(ReminderKind kind, ReminderSetting s, DateTime now) {
    var at = DateTime(now.year, now.month, now.day, s.hour, s.minute);
    if (kind == ReminderKind.weeklySummary) at = at.addDays(DateTime.sunday - at.weekday);
    if (at.isAfter(now)) return at;
    return at.addDays(kind == ReminderKind.weeklySummary ? 7 : 1);
  }

  /// Open planned meals within the next [days] days.
  static List<ScheduledReminder> plannedMeals(
    AppSettings settings,
    List<PlannedMeal> plan,
    DateTime now, {
    int days = 7,
  }) {
    if (!settings.reminder(ReminderKind.plannedMeal).enabled) return const [];
    final end = now.addDays(days);
    final result = <ScheduledReminder>[];
    for (final meal in plan) {
      if (meal.isConsumed) continue;
      final at = DateTime(
        meal.day.year,
        meal.day.month,
        meal.day.day,
        meal.category.defaultHour,
      ).subtract(plannedMealLead);
      if (at.isBefore(now) || at.isAfter(end)) continue;
      result.add(ScheduledReminder(
        id: _plannedMealBaseId + result.length,
        kind: ReminderKind.plannedMeal,
        at: at,
        title: tr('{c} podľa plánu', {'c': meal.category.label}),
        body: meal.name,
      ));
    }
    return result;
  }
}
