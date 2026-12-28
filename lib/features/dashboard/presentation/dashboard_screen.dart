import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/app_shell.dart';
import '../../../app/navigation.dart';
import '../../../core/extensions/date_time_x.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/nutrition.dart';
import '../../../shared/widgets/photo.dart';
import '../../analytics/presentation/charts/day_course_chart.dart';
import '../../food_diary/domain/meal.dart';
import '../../food_diary/presentation/meal_tile.dart';
import '../../meal_planner/domain/planned_meal.dart';
import '../../meal_planner/presentation/planned_meal_tile.dart';
import '../../recommendations/domain/recommendation.dart';
import '../../symptoms/domain/symptom.dart';
import '../../symptoms/presentation/symptom_editor.dart';
import '../../symptoms/presentation/symptom_tile.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  static String greeting(DateTime now, String name) {
    final base = switch (now.hour) {
      >= 4 && < 10 => tr('Dobré ráno'),
      >= 10 && < 18 => tr('Dobrý deň'),
      >= 18 && < 23 => tr('Dobrý večer'),
      _ => tr('Pokojnú noc'),
    };
    return name.isEmpty ? base : '$base, $name';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.watch(clockProvider);
    final name = ref.watch(profileProvider).value?.nickname ?? '';
    final data = combine2(
      combine2(ref.watch(mealsProvider), ref.watch(symptomsProvider), (m, s) => (m, s)),
      ref.watch(plannedMealsProvider),
      (d, p) => (d.$1, d.$2, p),
    );
    return AppPage(
      title: greeting(now, name),
      actions: [
        if (context.isCompact)
          Pressable(
            onPressed: () => context.push(Routes.more),
            semanticLabel: tr('Viac'),
            radius: 20,
            builder: (context, {required hovered, required pressed}) =>
                ExcludeSemantics(child: ProfileAvatar(name: name)),
          ),
      ],
      children: [
        Text(Fmt.fullDate(now), style: context.text.subhead),
        AsyncView(
          value: data,
          builder: (d) => _Content(now: now, meals: d.$1, symptoms: d.$2, plan: d.$3),
        ),
      ],
    );
  }
}

class _Content extends ConsumerWidget {
  const _Content({
    required this.now,
    required this.meals,
    required this.symptoms,
    required this.plan,
  });

  final DateTime now;
  final List<Meal> meals;
  final List<SymptomEntry> symptoms;
  final List<PlannedMeal> plan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todayMeals = meals.where((m) => m.consumedAt.isSameDay(now)).toList().reversed.toList();
    final todaySymptoms = symptoms.where((s) => s.startedAt.isSameDay(now)).toList();
    final lastTrouble = symptoms.where((s) => s.intensity > 0).firstOrNull;
    final todayPlan = plan.where((p) => p.day.isSameDay(now)).toList()
      ..sort((a, b) => a.category.index.compareTo(b.category.index));
    final engine = ref.watch(recommendationEngineProvider).value;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _QuickActions(),
        const SizedBox(height: Space.l),
        TwoPane(
          main: [
            _Summary(meals: todayMeals, symptoms: todaySymptoms, last: lastTrouble, now: now),
            DayCourseChart(day: now, meals: todayMeals, symptoms: todaySymptoms),
            AppSection(
              title: tr('Dnešné jedlá'),
              edgeToEdge: true,
              trailing: _SeeAll(route: Routes.diary),
              child: todayMeals.isEmpty
                  ? AppEmptyState(
                      compact: true,
                      icon: Icons.restaurant_rounded,
                      title: tr('Dnes ešte nič nezapísané'),
                      message: tr('Stačí názov a čas. Podrobnosti doplníš, keď budeš mať chvíľu.'),
                      actionLabel: tr('Pridať jedlo'),
                      onAction: () => context.push(Routes.mealEdit),
                    )
                  : Column(children: [for (final m in todayMeals) MealTile(m)]),
            ),
            AppSection(
              title: tr('Dnešné symptómy'),
              edgeToEdge: true,
              trailing: _SeeAll(route: Routes.symptoms),
              child: todaySymptoms.isEmpty
                  ? AppEmptyState(
                      compact: true,
                      icon: Icons.favorite_border_rounded,
                      title: tr('Žiadny záznam'),
                      message: tr('Aj pokojný deň sa oplatí zaznamenať, porovnania sú potom presnejšie.'),
                      actionLabel: tr('Zaznamenať symptóm'),
                      onAction: () => showSymptomEditor(context),
                    )
                  : Column(children: [for (final s in todaySymptoms) SymptomTile(s)]),
            ),
          ],
          side: [
            AppSection(
              title: tr('Plán na dnes'),
              edgeToEdge: true,
              trailing: _SeeAll(route: Routes.planner),
              child: todayPlan.isEmpty
                  ? AppEmptyState(
                      compact: true,
                      icon: Icons.calendar_month_rounded,
                      title: tr('Nič naplánované'),
                      message: tr('Naplánuj si jedlá dopredu a získaš aj nákupný zoznam.'),
                      actionLabel: tr('Otvoriť jedálniček'),
                      onAction: () => context.go(Routes.planner),
                    )
                  : Column(children: [for (final p in todayPlan) PlannedMealTile(p)]),
            ),
            if (engine?.rankRecipes().firstOrNull case final suggestion?)
              _RecipeSuggestion(suggestion),
            const _MedicalNote(),
          ],
        ),
      ],
    );
  }
}

class _SeeAll extends StatelessWidget {
  const _SeeAll({required this.route});

  final String route;

  @override
  Widget build(BuildContext context) => AppIconButton(
        icon: Icons.chevron_right_rounded,
        tooltip: tr('Zobraziť všetko'),
        color: context.colors.label3,
        onPressed: () => context.go(route),
      );
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) => Row(
        children: [
          for (final (i, (label, icon, color, action)) in [
            (
              tr('Jedlo'),
              Icons.restaurant_rounded,
              context.colors.accent,
              () => context.push(Routes.mealEdit)
            ),
            (
              tr('Symptóm'),
              Icons.favorite_rounded,
              context.colors.warning,
              () => showSymptomEditor(context)
            ),
            (
              tr('Skener'),
              Icons.center_focus_strong_rounded,
              context.colors.positive,
              () => context.go(Routes.scanner)
            ),
          ].indexed) ...[
            if (i > 0) const SizedBox(width: Space.m),
            Expanded(
              child: AppCard(
                semanticLabel: tr('Pridať: {l}', {'l': label}),
                padding: const EdgeInsets.symmetric(vertical: Space.m, horizontal: Space.s),
                onTap: action,
                child: Flex(
                  direction: context.isCompact ? Axis.vertical : Axis.horizontal,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconTile(icon, color: color),
                    const SizedBox(width: Space.m, height: 6),
                    Text(label, style: context.text.callout.semibold),
                  ],
                ),
              ),
            ),
          ],
        ],
      );
}

class _Summary extends StatelessWidget {
  const _Summary({
    required this.meals,
    required this.symptoms,
    required this.last,
    required this.now,
  });

  final List<Meal> meals;
  final List<SymptomEntry> symptoms;
  final SymptomEntry? last;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final nutrition = NutritionSummary.sum([
      for (final m in meals)
        for (final i in m.ingredients) i.nutrition,
    ]);
    final strongest =
        symptoms.isEmpty ? null : symptoms.reduce((a, b) => a.intensity >= b.intensity ? a : b);
    final kcal = nutrition[Nutrient.kcal];
    return ResponsiveGrid(
      // Two columns on phones, the last card then spans the row.
      minItemWidth: context.isCompact ? 150 : 200,
      spacing: Space.m,
      stretchLast: true,
      children: [
        _Stat(
          label: tr('Dnes zjedené'),
          value: plural(meals.length, 'jedlo', 'jedlá', 'jedál'),
          detail: kcal == null
              ? tr('energia neznáma')
              : '${nutrition.isPartial(Nutrient.kcal) ? 'min. ' : ''}${Fmt.number(kcal, decimals: 0)} kcal',
        ),
        _Stat(
          label: tr('Dnešné ťažkosti'),
          value: strongest == null
              ? tr('Bez záznamu')
              : tr('Najviac {n} z 10', {'n': strongest.intensity}),
          detail: strongest == null
              ? tr('zatiaľ nič zapísané')
              : '${strongest.typeName}, ${Fmt.time(strongest.startedAt)}',
          dot: strongest == null ? null : context.colors.intensity(strongest.intensity),
        ),
        _Stat(
          label: tr('Posledné ťažkosti'),
          value: last == null ? tr('Žiadne') : ago(now, last!.startedAt),
          detail: last == null ? tr('v celom denníku') : last!.typeName,
        ),
      ],
    );
  }

  static String ago(DateTime now, DateTime at) {
    final diff = now.difference(at);
    if (diff.inMinutes < 1) return tr('Práve teraz');
    if (diff.inHours < 1) return tr('Pred {n} min', {'n': diff.inMinutes});
    if (diff.inHours < 24) return tr('Pred {n} h', {'n': diff.inHours});
    final days = at.daysUntil(now);
    return days <= 1 ? tr('Včera') : tr('Pred {n} dňami', {'n': days});
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, required this.detail, this.dot});

  final String label;
  final String value;
  final String detail;
  final Color? dot;

  @override
  Widget build(BuildContext context) => AppCard(
        padding: const EdgeInsets.all(Space.l),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: context.text.footnote),
            const SizedBox(height: Space.xs),
            Row(
              children: [
                if (dot != null) ...[
                  Icon(Icons.circle, size: 10, color: dot),
                  const SizedBox(width: 6),
                ],
                Expanded(
                  child: Text(
                    value,
                    style: context.text.title3,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            Text(
              detail,
              style: context.text.footnote,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      );
}

class _RecipeSuggestion extends StatelessWidget {
  const _RecipeSuggestion(this.suggestion);

  final RankedRecipe suggestion;

  @override
  Widget build(BuildContext context) {
    final recipe = suggestion.recipe;
    return AppSection(
      title: tr('Tip na recept'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppPhoto(name: recipe.imagePath, width: 56, height: 56),
              const SizedBox(width: Space.m),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(recipe.title, style: context.text.headline),
                    Text(
                      [
                        recipe.category.label,
                        if (recipe.preparationMinutes != null) '${recipe.preparationMinutes} min',
                      ].join(' · '),
                      style: context.text.footnote,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.m),
          Text(suggestion.reasons.first, style: context.text.subhead),
          const SizedBox(height: Space.m),
          AppButton(
            label: tr('Zobraziť recept'),
            style: AppButtonStyle.tinted,
            small: true,
            onPressed: () => context.push(Routes.recipe(recipe.id)),
          ),
        ],
      ),
    );
  }
}

class _MedicalNote extends StatelessWidget {
  const _MedicalNote();

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: Space.s),
        child: Text(
          tr('Reflux Diary pomáha sledovať súvislosti, neurčuje diagnózu a nenahrádza lekára.'),
          style: context.text.footnote,
        ),
      );
}
