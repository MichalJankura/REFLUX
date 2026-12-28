import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/navigation.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/nutrition.dart';
import '../../../shared/widgets/photo.dart';
import '../domain/meal.dart';
import 'meal_actions.dart';

class MealTile extends ConsumerWidget {
  const MealTile(this.meal, {this.showDate = false, this.subtitle, super.key});

  final Meal meal;
  final bool showDate;
  final String? subtitle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kcal = meal.nutritionalValues[Nutrient.kcal];
    final partial = meal.nutritionalValues.isPartial(Nutrient.kcal);
    return AppListRow(
      leading: AppPhoto(name: meal.photoPath, width: 44, height: 44),
      title: meal.name,
      subtitle: subtitle ??
          [
            showDate ? Fmt.dateTime(meal.consumedAt) : Fmt.time(meal.consumedAt),
            meal.category.label,
            if (kcal != null)
              '${partial ? 'min. ' : ''}${Fmt.number(kcal, decimals: 0)} kcal',
          ].join(' · '),
      onTap: () => context.push(Routes.meal(meal.id)),
      onSecondaryTapAt: (position) =>
          showAppMenu(context, position, MealActions.menu(context, ref, meal)),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (meal.isDemo) AppBadge.demo(),
          Builder(
            builder: (button) => AppIconButton(
              icon: Icons.more_horiz_rounded,
              tooltip: tr('Možnosti: {n}', {'n': meal.name}),
              color: context.colors.label3,
              onPressed: () => showAppMenu(
                context,
                menuPositionBelow(button),
                MealActions.menu(context, ref, meal),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
