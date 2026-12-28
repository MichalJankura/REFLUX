import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/navigation.dart';
import '../../../core/extensions/date_time_x.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/nutrition.dart';
import '../domain/planned_meal.dart';
import 'planned_meal_actions.dart';
import 'planned_meal_editor.dart';

class PlannedMealTile extends ConsumerWidget {
  const PlannedMealTile(this.planned, {super.key});

  final PlannedMeal planned;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final kcal = planned.nutrition[Nutrient.kcal];
    final isFuture = planned.day.isAfter(DateTime.now().startOfDay);
    return AppListRow(
      leading: AppIconButton(
        icon: planned.isConsumed
            ? Icons.check_circle_rounded
            : Icons.radio_button_unchecked_rounded,
        tooltip: planned.isConsumed ? tr('Zjedené') : tr('Označiť ako zjedené'),
        color: planned.isConsumed ? c.positive : c.label3,
        size: 24,
        onPressed: planned.isConsumed || isFuture
            ? null
            : () => PlannedMealActions.consume(ref, planned),
      ),
      title: planned.name,
      subtitle: [
        planned.category.label,
        if (kcal != null) '${Fmt.number(kcal, decimals: 0)} kcal',
        if (planned.isConsumed) tr('zapísané v denníku'),
      ].join(' · '),
      onTap: () => planned.isConsumed
          ? context.push(Routes.meal(planned.consumedMealId!))
          : showPlannedMealEditor(context, planned: planned),
      onSecondaryTapAt: (p) =>
          showAppMenu(context, p, PlannedMealActions.menu(context, ref, planned)),
      trailing: Builder(
        builder: (button) => AppIconButton(
          icon: Icons.more_horiz_rounded,
          tooltip: tr('Možnosti: {n}', {'n': planned.name}),
          color: c.label3,
          onPressed: () => showAppMenu(
            context,
            menuPositionBelow(button),
            PlannedMealActions.menu(context, ref, planned),
          ),
        ),
      ),
    );
  }
}
