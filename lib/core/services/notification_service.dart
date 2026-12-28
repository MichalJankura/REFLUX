import 'dart:async';
import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../../features/meal_planner/domain/planned_meal.dart';
import '../../features/settings/domain/app_settings.dart';
import '../../features/settings/domain/reminder_planner.dart';

abstract class NotificationService {
  /// False when reminders only work while the app is running.
  bool get worksInBackground;
  Future<bool> requestPermission();
  Future<void> reschedule(AppSettings settings, List<PlannedMeal> plan);
  Future<void> cancelAll();
}

/// Used in tests and wherever the platform has no notifications.
class NoopNotificationService implements NotificationService {
  const NoopNotificationService();

  @override
  bool get worksInBackground => false;

  @override
  Future<bool> requestPermission() async => false;

  @override
  Future<void> reschedule(AppSettings settings, List<PlannedMeal> plan) async {}

  @override
  Future<void> cancelAll() async {}
}

/// Android and iOS hand schedules to the system. An unpackaged Windows app
/// cannot reliably cancel scheduled toasts, so there timers inside the running
/// app show them instead.
class LocalNotificationService implements NotificationService {
  final _plugin = FlutterLocalNotificationsPlugin();
  Future<bool>? _ready;
  final List<Timer> _timers = [];

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'reminders',
      'Pripomienky',
      channelDescription: 'Pripomienky na vedenie denníka',
    ),
    iOS: DarwinNotificationDetails(),
    windows: WindowsNotificationDetails(),
  );

  @override
  bool get worksInBackground => !Platform.isWindows;

  /// Reminders are optional: a failure here must never break the app.
  Future<bool> _ensureReady() => _ready ??= () async {
        try {
          tz_data.initializeTimeZones();
          final zone = await FlutterTimezone.getLocalTimezone();
          tz.setLocalLocation(tz.getLocation(zone.identifier));
          await _plugin.initialize(
            settings: const InitializationSettings(
              android: AndroidInitializationSettings('@drawable/ic_notification'),
              iOS: DarwinInitializationSettings(
                requestAlertPermission: false,
                requestBadgePermission: false,
                requestSoundPermission: false,
              ),
              windows: WindowsInitializationSettings(
                appName: 'Reflux Diary',
                appUserModelId: 'RefluxDiary.RefluxDiary.App.1',
                guid: '8d3b2c1e-5a47-4f0b-9c62-7e1f0a9b4d35',
              ),
            ),
          );
          return true;
        } catch (_) {
          return false;
        }
      }();

  @override
  Future<bool> requestPermission() async {
    if (!await _ensureReady()) return false;
    if (Platform.isAndroid) {
      return await _plugin
              .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
              ?.requestNotificationsPermission() ??
          false;
    }
    if (Platform.isIOS) {
      return await _plugin
              .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()
              ?.requestPermissions(alert: true, sound: true) ??
          false;
    }
    return true;
  }

  @override
  Future<void> reschedule(AppSettings settings, List<PlannedMeal> plan) async {
    final now = DateTime.now();
    final repeating = ReminderPlanner.repeating(settings, now);
    final planned = ReminderPlanner.plannedMeals(settings, plan, now);
    if (Platform.isWindows) {
      _scheduleTimers(settings, plan, [...repeating, ...planned], now);
      return;
    }
    if (!await _ensureReady()) return;
    try {
      await _plugin.cancelAll();
      for (final r in repeating) {
        await _schedule(
          r,
          repeat: r.kind == ReminderKind.weeklySummary
              ? DateTimeComponents.dayOfWeekAndTime
              : DateTimeComponents.time,
        );
      }
      for (final r in planned) {
        await _schedule(r);
      }
    } catch (_) {
      // For example a revoked permission. Settings stay saved and are applied
      // again on the next change or launch.
    }
  }

  Future<void> _schedule(ScheduledReminder r, {DateTimeComponents? repeat}) =>
      _plugin.zonedSchedule(
        id: r.id,
        title: r.title,
        body: r.body,
        scheduledDate: tz.TZDateTime.from(r.at, tz.local),
        notificationDetails: _details,
        // Inexact alarms need no special permission.
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: repeat,
      );

  void _scheduleTimers(
    AppSettings settings,
    List<PlannedMeal> plan,
    List<ScheduledReminder> reminders,
    DateTime now,
  ) {
    _clearTimers();
    if (reminders.isEmpty) return;
    final horizon = now.add(const Duration(hours: 24));
    for (final r in reminders.where((r) => r.at.isBefore(horizon))) {
      _timers.add(Timer(r.at.difference(now), () async {
        if (!await _ensureReady()) return;
        try {
          await _plugin.show(
            id: r.id,
            title: r.title,
            body: r.body,
            notificationDetails: _details,
          );
        } catch (_) {
          // Toasts can be disabled in Windows settings.
        }
      }));
    }
    // Picks up the next day while the app stays open.
    _timers.add(Timer(const Duration(hours: 24), () => reschedule(settings, plan)));
  }

  void _clearTimers() {
    for (final t in _timers) {
      t.cancel();
    }
    _timers.clear();
  }

  @override
  Future<void> cancelAll() async {
    _clearTimers();
    if (Platform.isWindows || !await _ensureReady()) return;
    try {
      await _plugin.cancelAll();
    } catch (_) {
      // Nothing scheduled.
    }
  }
}
