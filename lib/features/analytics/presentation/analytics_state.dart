import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/date_time_x.dart';
import '../domain/analytics_engine.dart';
import '../domain/analytics_models.dart';
import '../domain/meal_factor.dart';

enum AnalyticsPeriod { day, week, month, quarter, custom }

/// Everything the user can set on the analytics screen.
class AnalyticsView {
  const AnalyticsView({
    required this.period,
    required this.range,
    this.symptomTypeIds = const {},
    this.factor,
    this.isComparing = false,
    this.customCompare,
  });

  final AnalyticsPeriod period;
  final DateRange range;
  final Set<String> symptomTypeIds;
  final MealFactor? factor;
  final bool isComparing;

  /// Start of a hand-picked comparison period; null means the previous one.
  final DateTime? customCompare;

  AnalyticsFilter get filter =>
      AnalyticsFilter(range: range, symptomTypeIds: symptomTypeIds, factor: factor);

  int get days => range.from.daysUntil(range.to);

  DateRange get compareRange => customCompare == null
      ? (period == AnalyticsPeriod.month
          // Calendar months differ in length.
          ? DateRange(DateTime(range.from.year, range.from.month - 1), range.from)
          : AnalyticsEngine.previous(range))
      : DateRange(customCompare!, customCompare!.addDays(days));

  AnalyticsView copyWith({
    AnalyticsPeriod? period,
    DateRange? range,
    Set<String>? symptomTypeIds,
    MealFactor? Function()? factor,
    bool? isComparing,
    DateTime? Function()? customCompare,
  }) =>
      AnalyticsView(
        period: period ?? this.period,
        range: range ?? this.range,
        symptomTypeIds: symptomTypeIds ?? this.symptomTypeIds,
        factor: factor == null ? this.factor : factor(),
        isComparing: isComparing ?? this.isComparing,
        customCompare: customCompare == null ? this.customCompare : customCompare(),
      );
}

final analyticsViewProvider =
    NotifierProvider<AnalyticsViewNotifier, AnalyticsView>(AnalyticsViewNotifier.new);

class AnalyticsViewNotifier extends Notifier<AnalyticsView> {
  @override
  AnalyticsView build() => AnalyticsView(
        period: AnalyticsPeriod.month,
        range: rangeFor(AnalyticsPeriod.month, DateTime.now()),
      );

  static DateRange rangeFor(AnalyticsPeriod period, DateTime anchor) {
    final day = anchor.startOfDay;
    return switch (period) {
      AnalyticsPeriod.day => DateRange(day, day.addDays(1)),
      AnalyticsPeriod.week => DateRange(day.startOfWeek, day.startOfWeek.addDays(7)),
      AnalyticsPeriod.quarter => DateRange(
          DateTime(day.year, day.month - 2),
          DateTime(day.year, day.month + 1),
        ),
      _ => DateRange(day.startOfMonth, DateTime(day.year, day.month + 1)),
    };
  }

  void setPeriod(AnalyticsPeriod period) {
    if (period == AnalyticsPeriod.custom) {
      state = state.copyWith(period: period);
      return;
    }
    // Stays around the period being viewed, but never jumps into the future.
    final last = state.range.to.addDays(-1);
    final now = DateTime.now();
    state = state.copyWith(
      period: period,
      range: rangeFor(period, last.isAfter(now) ? now : last),
      customCompare: () => null,
    );
  }

  void setMonth(DateTime month) => state = state.copyWith(
        period: AnalyticsPeriod.month,
        range: rangeFor(AnalyticsPeriod.month, month),
        customCompare: () => null,
      );

  void setCustomRange(DateTime from, DateTime lastDay) => state = state.copyWith(
        period: AnalyticsPeriod.custom,
        range: DateRange(from.startOfDay, lastDay.startOfDay.addDays(1)),
        customCompare: () => null,
      );

  void shift(int direction) {
    final r = state.range;
    final range = switch (state.period) {
      AnalyticsPeriod.month => DateRange(
          DateTime(r.from.year, r.from.month + direction),
          DateTime(r.from.year, r.from.month + direction + 1),
        ),
      AnalyticsPeriod.quarter => DateRange(
          DateTime(r.from.year, r.from.month + 3 * direction),
          DateTime(r.from.year, r.from.month + 3 * direction + 3),
        ),
      _ => DateRange(r.from.addDays(state.days * direction), r.to.addDays(state.days * direction)),
    };
    state = state.copyWith(range: range, customCompare: () => null);
  }

  void setSymptoms(Set<String> ids) => state = state.copyWith(symptomTypeIds: ids);

  void setFactor(MealFactor? factor) => state = state.copyWith(factor: () => factor);

  void setComparing(bool value) =>
      state = state.copyWith(isComparing: value, customCompare: () => null);

  void setCompareStart(DateTime start) =>
      state = state.copyWith(isComparing: true, customCompare: () => start.startOfDay);

  void clearFilters() => state = state.copyWith(symptomTypeIds: const {}, factor: () => null);
}
