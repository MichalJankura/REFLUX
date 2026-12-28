import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../core/extensions/date_time_x.dart';
import '../domain/planned_meal.dart';
import '../domain/shopping_list.dart';

/// Meals planned for the week starting on the given Monday.
final weekPlanProvider = Provider.family<List<PlannedMeal>, DateTime>((ref, week) {
  final end = week.addDays(7);
  return [
    for (final p in ref.watch(plannedMealsProvider).value ?? const <PlannedMeal>[])
      if (!p.day.isBefore(week) && p.day.isBefore(end)) p,
  ];
});

final _shoppingStateProvider = StreamProvider.family<List<ShoppingItem>, DateTime>(
  (ref, week) => ref.watch(plannerRepositoryProvider).watchShoppingState(week),
);

/// Computed items of the plan merged with stored ticks and manual items.
final shoppingListProvider =
    Provider.family<AsyncValue<List<ShoppingItem>>, DateTime>((ref, week) {
  final plan = ref.watch(weekPlanProvider(week));
  return combine2(ref.watch(plannedMealsProvider), ref.watch(_shoppingStateProvider(week)),
      (_, stored) {
    final checked = {for (final i in stored) if (i.isChecked && !i.isCustom) i.key};
    return [
      ...ShoppingListBuilder.build(plan, checked: checked),
      for (final i in stored) if (i.isCustom) i,
    ];
  });
});
