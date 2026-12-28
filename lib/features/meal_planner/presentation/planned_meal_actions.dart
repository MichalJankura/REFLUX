import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../core/extensions/date_time_x.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/ids.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/food_enums.dart';
import '../../food_diary/domain/meal_factory.dart';
import '../domain/planned_meal.dart';
import 'planned_meal_editor.dart';

abstract final class PlannedMealActions {
  static Future<bool> consume(WidgetRef ref, PlannedMeal planned) async {
    if (planned.day.isAfter(DateTime.now())) {
      showAppMessage(tr('Budúce jedlo sa ešte nedá označiť ako zjedené.'));
      return false;
    }
    final consumeMeal = ref.read(consumePlannedMealProvider);
    final meals = ref.read(mealRepositoryProvider);
    String? mealId;
    return runWithFeedback(
      () async => mealId = (await consumeMeal(planned)).id,
      success: tr('Zapísané v denníku: {n}', {'n': planned.name}),
      undoLabel: tr('Vrátiť'),
      // Deleting the diary entry also reopens the plan.
      onUndo: () async {
        if (mealId != null) await meals.deleteMeal(mealId!);
      },
    );
  }

  static Future<bool> delete(WidgetRef ref, PlannedMeal planned) {
    final repository = ref.read(plannerRepositoryProvider);
    return runWithFeedback(
      () => repository.deletePlannedMeal(planned.id),
      success: tr('Jedlo bolo odstránené z plánu.'),
      undoLabel: tr('Vrátiť'),
      onUndo: () => repository.savePlannedMeal(planned),
    );
  }

  static Future<bool> move(
    WidgetRef ref,
    PlannedMeal planned,
    DateTime day,
    MealCategory category,
  ) {
    final repository = ref.read(plannerRepositoryProvider);
    return runWithFeedback(
      () => repository.savePlannedMeal(
        planned.copyWith(day: day, category: category, updatedAt: DateTime.now()),
      ),
      success: tr('Presunuté: {d}, {c}', {
        'd': Fmt.relativeDay(day),
        'c': category.label.toLowerCase(),
      }),
      undoLabel: tr('Vrátiť'),
      onUndo: () => repository.savePlannedMeal(planned),
    );
  }

  static Future<bool> copyTo(WidgetRef ref, PlannedMeal planned, DateTime day) {
    final now = DateTime.now();
    return runWithFeedback(
      () => ref.read(plannerRepositoryProvider).savePlannedMeal(PlannedMeal(
            id: newId(),
            day: day,
            category: planned.category,
            name: planned.name,
            recipeId: planned.recipeId,
            servings: planned.servings,
            ingredients: MealFactory.withNewIds(planned.ingredients),
            notes: planned.notes,
            createdAt: now,
            updatedAt: now,
          )),
      success: tr('Skopírované: {d}', {'d': Fmt.relativeDay(day)}),
    );
  }

  static List<MenuAction> menu(BuildContext context, WidgetRef ref, PlannedMeal p) => [
        if (p.isConsumed)
          MenuAction(
            tr('Otvoriť v denníku'),
            Icons.menu_book_rounded,
            () => context.push(Routes.meal(p.consumedMealId!)),
          )
        else ...[
          MenuAction(
            tr('Označiť ako zjedené'),
            Icons.check_circle_outline_rounded,
            () => consume(ref, p),
          ),
          MenuAction(
            tr('Upraviť'),
            Icons.edit_rounded,
            () => showPlannedMealEditor(context, planned: p),
          ),
          MenuAction(
            tr('Presunúť'),
            Icons.drive_file_move_rounded,
            () => showMoveSheet(context, p),
          ),
        ],
        MenuAction(
          tr('Kopírovať na ďalší deň'),
          Icons.copy_rounded,
          () => copyTo(ref, p, p.day.addDays(1)),
        ),
        if (p.recipeId != null)
          MenuAction(
            tr('Zobraziť recept'),
            Icons.restaurant_rounded,
            () => context.push(Routes.recipe(p.recipeId!)),
          ),
        MenuAction(
          tr('Odstrániť z plánu'),
          Icons.delete_outline_rounded,
          () => delete(ref, p),
          destructive: true,
        ),
      ];
}

/// Move without drag and drop: works with touch, keyboard and screen readers.
Future<void> showMoveSheet(BuildContext context, PlannedMeal planned) =>
    showAppSheet<void>(context, maxWidth: 440, (_) => _MoveSheet(planned));

class _MoveSheet extends ConsumerStatefulWidget {
  const _MoveSheet(this.planned);

  final PlannedMeal planned;

  @override
  ConsumerState<_MoveSheet> createState() => _MoveSheetState();
}

class _MoveSheetState extends ConsumerState<_MoveSheet> {
  late DateTime _day = widget.planned.day;
  late MealCategory _category = widget.planned.category;

  @override
  Widget build(BuildContext context) {
    final week = widget.planned.day.startOfWeek;
    return AppBottomSheet(
      title: tr('Presunúť jedlo'),
      footer: AppButton(
        label: tr('Presunúť'),
        expand: true,
        onPressed: () async {
          if (await PlannedMealActions.move(ref, widget.planned, _day, _category) &&
              context.mounted) {
            Navigator.pop(context);
          }
        },
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.planned.name, style: context.text.headline),
          const SizedBox(height: Space.l),
          FieldLabel(tr('Deň')),
          Wrap(
            spacing: Space.s,
            runSpacing: Space.s,
            children: [
              for (var i = 0; i < 14; i++)
                AppChip(
                  label: '${Fmt.weekdayShort(week.addDays(i))} ${Fmt.dayMonth(week.addDays(i))}',
                  selected: _day.isSameDay(week.addDays(i)),
                  onTap: () => setState(() => _day = week.addDays(i)),
                ),
            ],
          ),
          const SizedBox(height: Space.l),
          FieldLabel(tr('Časť dňa')),
          Wrap(
            spacing: Space.s,
            runSpacing: Space.s,
            children: [
              for (final c in MealCategory.planner)
                AppChip(
                  label: c.label,
                  selected: c == _category,
                  onTap: () => setState(() => _category = c),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
