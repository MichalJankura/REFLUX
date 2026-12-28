import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../core/extensions/date_time_x.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/nutrition.dart';
import '../domain/planned_meal.dart';
import 'planned_meal_actions.dart';
import 'planned_meal_editor.dart';
import 'planned_meal_tile.dart';
import 'planner_providers.dart';
import 'shopping_list_view.dart';

enum _Tab { plan, nutrition, shopping }

class PlannerScreen extends ConsumerStatefulWidget {
  const PlannerScreen({super.key});

  @override
  ConsumerState<PlannerScreen> createState() => _PlannerScreenState();
}

class _PlannerScreenState extends ConsumerState<PlannerScreen> {
  late DateTime _week = DateTime.now().startOfWeek;
  late DateTime _day = DateTime.now().startOfDay;
  _Tab _tab = _Tab.plan;

  void _shift(int weeks) => setState(() {
        _week = _week.addDays(7 * weeks);
        _day = _day.addDays(7 * weeks);
      });

  @override
  Widget build(BuildContext context) {
    final isCurrent = _week == DateTime.now().startOfWeek;
    return AppPage(
      title: tr('Jedálniček'),
      maxWidth: 1360,
      actions: [
        AppIconButton(
          icon: Icons.add_rounded,
          tooltip: tr('Naplánovať jedlo'),
          filled: true,
          onPressed: () => showPlannedMealEditor(context, day: _day),
        ),
      ],
      children: [
        Row(
          children: [
            AppIconButton(
              icon: Icons.chevron_left_rounded,
              tooltip: tr('Predchádzajúci týždeň'),
              filled: true,
              onPressed: () => _shift(-1),
            ),
            Expanded(
              child: Text(
                '${Fmt.dayMonth(_week)} – ${Fmt.date(_week.addDays(6))}',
                style: context.text.headline,
                textAlign: TextAlign.center,
              ),
            ),
            if (!isCurrent)
              AppButton(
                label: tr('Dnes'),
                small: true,
                style: AppButtonStyle.secondary,
                onPressed: () => setState(() {
                  _week = DateTime.now().startOfWeek;
                  _day = DateTime.now().startOfDay;
                }),
              ),
            AppIconButton(
              icon: Icons.chevron_right_rounded,
              tooltip: tr('Nasledujúci týždeň'),
              filled: true,
              onPressed: () => _shift(1),
            ),
          ],
        ),
        AppSegmentedControl(
          segments: {
            _Tab.plan: tr('Plán'),
            _Tab.nutrition: tr('Výživa'),
            _Tab.shopping: tr('Nákup'),
          },
          selected: _tab,
          onChanged: (t) => setState(() => _tab = t),
        ),
        AsyncView(
          value: ref.watch(plannedMealsProvider),
          builder: (_) {
            final plan = ref.watch(weekPlanProvider(_week));
            return switch (_tab) {
              _Tab.plan => LayoutBuilder(
                  builder: (context, constraints) => constraints.maxWidth >= 860
                      ? _WeekGrid(week: _week, plan: plan)
                      : _DayPlan(
                          week: _week,
                          day: _day,
                          plan: plan,
                          onDay: (d) => setState(() => _day = d),
                        ),
                ),
              _Tab.nutrition => _WeekNutrition(week: _week, plan: plan),
              _Tab.shopping => ShoppingListView(week: _week),
            };
          },
        ),
      ],
    );
  }
}

/// Seven columns by five slots with drag and drop.
class _WeekGrid extends StatelessWidget {
  const _WeekGrid({required this.week, required this.plan});

  final DateTime week;
  final List<PlannedMeal> plan;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return AppCard(
      padding: const EdgeInsets.all(Space.s),
      child: Column(
        children: [
          Row(
            children: [
              const SizedBox(width: 78),
              for (var i = 0; i < 7; i++)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: Space.s),
                    child: Column(
                      children: [
                        Text(Fmt.weekdayShort(week.addDays(i)), style: context.text.caption),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
                          decoration: BoxDecoration(
                            color: week.addDays(i).isToday ? c.accent : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${week.addDays(i).day}',
                            style: context.text.headline.tabular
                                .colored(week.addDays(i).isToday ? c.onAccent : c.label),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          for (final slot in MealCategory.planner) ...[
            const Divider(height: 1, thickness: 0.7),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: 78,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(Space.s, Space.m, Space.xs, 0),
                      child: Text(slot.label, style: context.text.caption),
                    ),
                  ),
                  for (var i = 0; i < 7; i++)
                    Expanded(
                      child: _Slot(
                        day: week.addDays(i),
                        category: slot,
                        meals: [
                          for (final p in plan)
                            if (p.category == slot && p.day.isSameDay(week.addDays(i))) p,
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Slot extends ConsumerWidget {
  const _Slot({required this.day, required this.category, required this.meals});

  final DateTime day;
  final MealCategory category;
  final List<PlannedMeal> meals;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    return DragTarget<PlannedMeal>(
      onWillAcceptWithDetails: (d) =>
          !(d.data.day.isSameDay(day) && d.data.category == category),
      onAcceptWithDetails: (d) => PlannedMealActions.move(ref, d.data, day, category),
      builder: (context, candidates, _) => AnimatedContainer(
        duration: Motion.fast,
        margin: const EdgeInsets.all(2),
        padding: const EdgeInsets.all(2),
        constraints: const BoxConstraints(minHeight: 78),
        decoration: BoxDecoration(
          color: candidates.isNotEmpty ? c.tint(c.accent) : Colors.transparent,
          borderRadius: BorderRadius.circular(Radii.s),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final m in meals) _GridMeal(m),
            Expanded(
              child: Pressable(
                semanticLabel: tr('Naplánovať: {d}, {c}', {
                  'd': Fmt.fullDate(day),
                  'c': category.label,
                }),
                radius: Radii.s,
                scale: 1,
                onPressed: () => showPlannedMealEditor(context, day: day, category: category),
                builder: (context, {required hovered, required pressed}) => Container(
                  constraints: const BoxConstraints(minHeight: 26),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: hovered ? c.fill : Colors.transparent,
                    borderRadius: BorderRadius.circular(Radii.s),
                  ),
                  child: Icon(
                    Icons.add_rounded,
                    size: 16,
                    color: c.label3.withValues(alpha: hovered || meals.isEmpty ? 0.9 : 0),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GridMeal extends ConsumerWidget {
  const _GridMeal(this.meal);

  final PlannedMeal meal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final tone = meal.isConsumed ? c.positive : c.accent;
    Widget body({bool hovered = false}) => Container(
          margin: const EdgeInsets.only(bottom: 3),
          padding: const EdgeInsets.fromLTRB(8, 6, 6, 6),
          decoration: BoxDecoration(
            color: tone.withValues(alpha: hovered ? 0.2 : 0.12),
            borderRadius: BorderRadius.circular(Radii.s),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                meal.name,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: context.text.caption.copyWith(color: c.label, fontWeight: FontWeight.w600),
              ),
              Row(
                children: [
                  if (meal.isConsumed) ...[
                    Icon(Icons.check_circle_rounded, size: 12, color: tone),
                    const SizedBox(width: 3),
                  ],
                  if (meal.nutrition[Nutrient.kcal] case final kcal?)
                    Flexible(
                      child: Text(
                        '${Fmt.number(kcal, decimals: 0)} kcal',
                        style: context.text.caption.copyWith(fontWeight: FontWeight.w400),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
              ),
            ],
          ),
        );

    final tile = Pressable(
      radius: Radii.s,
      scale: 1,
      semanticLabel: '${meal.name}${meal.isConsumed ? ', ${tr('zjedené')}' : ''}',
      onPressed: () => meal.isConsumed
          ? context.push(Routes.meal(meal.consumedMealId!))
          : showPlannedMealEditor(context, planned: meal),
      onSecondaryTapAt: (p) =>
          showAppMenu(context, p, PlannedMealActions.menu(context, ref, meal)),
      builder: (context, {required hovered, required pressed}) => body(hovered: hovered),
    );
    // What was eaten stays on the day it was eaten.
    if (meal.isConsumed) return tile;
    // No LayoutBuilder here: the grid row measures its intrinsic height.
    return Draggable<PlannedMeal>(
        data: meal,
        feedback: Material(
          color: Colors.transparent,
          child: Container(
            width: 130,
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: BorderRadius.circular(Radii.s),
              boxShadow: const [
                BoxShadow(color: Color(0x33000000), blurRadius: 14, offset: Offset(0, 5)),
              ],
            ),
            child: body(),
          ),
        ),
        childWhenDragging: Opacity(opacity: 0.35, child: body()),
        child: tile,
    );
  }
}

/// One day at a time for narrow screens.
class _DayPlan extends StatelessWidget {
  const _DayPlan({
    required this.week,
    required this.day,
    required this.plan,
    required this.onDay,
  });

  final DateTime week;
  final DateTime day;
  final List<PlannedMeal> plan;
  final ValueChanged<DateTime> onDay;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dayMeals = plan.where((p) => p.day.isSameDay(day)).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            for (var i = 0; i < 7; i++)
              Expanded(
                child: () {
                  final d = week.addDays(i);
                  final selected = d.isSameDay(day);
                  final count = plan.where((p) => p.day.isSameDay(d)).length;
                  return Pressable(
                    onPressed: () => onDay(d),
                    selected: selected,
                    semanticLabel:
                        '${Fmt.fullDate(d)}, ${plural(count, 'jedlo', 'jedlá', 'jedál')}',
                    builder: (context, {required hovered, required pressed}) => Container(
                      margin: const EdgeInsets.all(2),
                      padding: const EdgeInsets.symmetric(vertical: Space.s),
                      decoration: BoxDecoration(
                        color: selected ? c.accent : (hovered ? c.fill : Colors.transparent),
                        borderRadius: BorderRadius.circular(Radii.m),
                      ),
                      child: ExcludeSemantics(
                        child: Column(
                          children: [
                            Text(
                              Fmt.weekdayShort(d),
                              style: context.text.caption
                                  .colored(selected ? c.onAccent : c.label2),
                            ),
                            Text(
                              '${d.day}',
                              style: context.text.headline.tabular.colored(selected
                                  ? c.onAccent
                                  : d.isToday
                                      ? c.accent
                                      : c.label),
                            ),
                            Icon(
                              Icons.circle,
                              size: 5,
                              color: (selected ? c.onAccent : c.accent)
                                  .withValues(alpha: count > 0 ? 1 : 0),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }(),
              ),
          ],
        ),
        const SizedBox(height: Space.l),
        for (final slot in MealCategory.planner) ...[
          AppListGroup(
            header: slot.label,
            children: [
              for (final p in dayMeals)
                if (p.category == slot) PlannedMealTile(p),
              AppListRow(
                leading: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Icon(Icons.add_rounded, size: 20, color: c.accent),
                ),
                title: tr('Pridať jedlo'),
                onTap: () => showPlannedMealEditor(context, day: day, category: slot),
              ),
            ],
          ),
          const SizedBox(height: Space.l),
        ],
      ],
    );
  }
}

class _WeekNutrition extends StatelessWidget {
  const _WeekNutrition({required this.week, required this.plan});

  final DateTime week;
  final List<PlannedMeal> plan;

  static NutritionSummary _sum(Iterable<PlannedMeal> meals) => NutritionSummary.sum([
        for (final p in meals)
          for (final i in p.ingredients) i.nutrition,
      ]);

  @override
  Widget build(BuildContext context) {
    if (plan.isEmpty) {
      return AppEmptyState(
        icon: Icons.calendar_month_rounded,
        title: tr('Tento týždeň nie je nič naplánované'),
        message: tr('Pridaj jedlá do plánu a uvidíš ich súčet podľa dní.'),
      );
    }
    final planned = {for (final p in plan) p.day.dayKey}.length;
    final total = _sum(plan);
    const columns = [Nutrient.kcal, Nutrient.protein, Nutrient.carbs, Nutrient.fat];
    String cell(NutritionSummary n, Nutrient x) => n[x] == null
        ? '–'
        : '${n.isPartial(x) ? '≥ ' : ''}${Fmt.number(n[x], decimals: 0)}';
    TableRow row(String label, NutritionSummary n, {bool bold = false}) => TableRow(
          children: [
            for (final (i, text) in [label, for (final x in columns) cell(n, x)].indexed)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 9),
                child: Text(
                  text,
                  textAlign: i == 0 ? TextAlign.left : TextAlign.right,
                  style: bold ? context.text.callout.tabular.semibold : context.text.callout.tabular,
                ),
              ),
          ],
        );
    return AppSection(
      title: tr('Naplánovaná výživa'),
      subtitle: tr('Súčet všetkých naplánovaných porcií. Orientačné hodnoty, nie cieľ.'),
      child: Table(
        columnWidths: const {0: FlexColumnWidth(1.7)},
        border: TableBorder(
          horizontalInside: BorderSide(color: context.colors.separator, width: 0.7),
        ),
        children: [
          TableRow(
            children: [
              Text(tr('Deň'), style: context.text.caption),
              for (final n in columns)
                Text(
                  '${n.label} (${n.unit})',
                  style: context.text.caption,
                  textAlign: TextAlign.right,
                ),
            ],
          ),
          for (var i = 0; i < 7; i++)
            row(
              '${Fmt.weekdayShort(week.addDays(i))} ${Fmt.dayMonth(week.addDays(i))}',
              _sum(plan.where((p) => p.day.isSameDay(week.addDays(i)))),
            ),
          row(tr('Spolu'), total, bold: true),
          row(tr('Priemer na deň s plánom'), total.scale(1 / planned), bold: true),
        ],
      ),
    );
  }
}
