import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../core/extensions/date_time_x.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/text_search.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/nutrition.dart';
import '../../symptoms/domain/symptom.dart';
import '../../symptoms/presentation/symptom_tile.dart';
import '../domain/meal.dart';
import 'meal_tile.dart';

/// History of meals grouped by day, with the symptoms of that day in between.
class DiaryScreen extends ConsumerStatefulWidget {
  const DiaryScreen({super.key});

  @override
  ConsumerState<DiaryScreen> createState() => _DiaryScreenState();
}

class _DiaryScreenState extends ConsumerState<DiaryScreen> {
  String _query = '';
  MealCategory? _category;
  bool _withSymptoms = true;
  DateTime? _day;

  @override
  Widget build(BuildContext context) {
    final data = combine2(
      ref.watch(mealsProvider),
      ref.watch(symptomsProvider),
      (m, s) => (m, s),
    );
    return AppPage(
      title: tr('Denník'),
      maxWidth: 860,
      actions: [
        AppIconButton(
          icon: Icons.calendar_today_rounded,
          tooltip: tr('Vybrať deň'),
          size: 18,
          onPressed: () async {
            final picked = await showAppDatePicker(
              context,
              title: tr('Vybrať deň'),
              initial: _day ?? DateTime.now(),
              withTime: false,
            );
            if (picked != null) setState(() => _day = picked);
          },
        ),
        AppIconButton(
          icon: Icons.add_rounded,
          tooltip: tr('Pridať jedlo'),
          filled: true,
          onPressed: () => context.push(Routes.mealEdit),
        ),
      ],
      slivers: [
        SliverToBoxAdapter(child: _filters()),
        if (data.value case (final meals, final symptoms)?)
          _list(meals, symptoms)
        else
          SliverToBoxAdapter(
            child: AsyncView(value: data, builder: (_) => const SizedBox.shrink()),
          ),
      ],
    );
  }

  Widget _filters() => Padding(
        padding: const EdgeInsets.only(bottom: Space.l),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppSearchField(
              hint: tr('Hľadať jedlo alebo ingredienciu'),
              onChanged: (v) => setState(() => _query = v),
            ),
            const SizedBox(height: Space.m),
            AppChipRow(
              children: [
                if (_day != null)
                  AppChip(
                    label: Fmt.relativeDay(_day!),
                    selected: true,
                    icon: Icons.close_rounded,
                    onTap: () => setState(() => _day = null),
                  ),
                for (final c in MealCategory.values)
                  AppChip(
                    label: c.label,
                    selected: _category == c,
                    onTap: () => setState(() => _category = _category == c ? null : c),
                  ),
                AppChip(
                  label: tr('Zobraziť symptómy'),
                  selected: _withSymptoms,
                  onTap: () => setState(() => _withSymptoms = !_withSymptoms),
                ),
              ],
            ),
          ],
        ),
      );

  Widget _list(List<Meal> meals, List<SymptomEntry> symptoms) {
    final searching = _query.trim().isNotEmpty || _category != null;
    final days = <String, List<Object>>{};
    for (final m in meals) {
      if (_day != null && !m.consumedAt.isSameDay(_day!)) continue;
      if (_category != null && m.category != _category) continue;
      if (!matchesQuery(_query, [m.name, for (final i in m.ingredients) i.name])) continue;
      days.putIfAbsent(m.consumedAt.dayKey, () => []).add(m);
    }
    // Symptoms cannot match a meal search, so they would only be noise there.
    if (_withSymptoms && !searching) {
      for (final s in symptoms) {
        if (_day != null && !s.startedAt.isSameDay(_day!)) continue;
        days.putIfAbsent(s.startedAt.dayKey, () => []).add(s);
      }
    }
    if (days.isEmpty) {
      return SliverToBoxAdapter(
        child: meals.isEmpty && !searching && _day == null
          ? AppEmptyState(
              icon: Icons.menu_book_rounded,
              title: tr('Denník je zatiaľ prázdny'),
              message: tr('Pridaj prvé jedlo. Stačí názov a čas, ostatné môžeš doplniť neskôr.'),
              actionLabel: tr('Pridať jedlo'),
              onAction: () => context.push(Routes.mealEdit),
            )
          : AppEmptyState(
              icon: Icons.search_off_rounded,
              title: tr('Nič sa nenašlo'),
              message: tr('Skús iné hľadanie alebo zruš niektorý filter.'),
              actionLabel: _day == null && _category == null ? null : tr('Zrušiť filtre'),
              onAction: () => setState(() {
                _day = null;
                _category = null;
              }),
            ),
      );
    }
    final keys = days.keys.toList()..sort((a, b) => b.compareTo(a));
    return SliverList.separated(
      itemCount: keys.length,
      separatorBuilder: (_, _) => const SizedBox(height: Space.xl),
      itemBuilder: (context, i) => _DayGroup(day: dayFromKey(keys[i]), entries: days[keys[i]]!),
    );
  }
}

class _DayGroup extends StatelessWidget {
  const _DayGroup({required this.day, required this.entries});

  final DateTime day;
  final List<Object> entries;

  static DateTime _time(Object e) => e is Meal ? e.consumedAt : (e as SymptomEntry).startedAt;

  @override
  Widget build(BuildContext context) {
    final sorted = [...entries]..sort((a, b) => _time(a).compareTo(_time(b)));
    final meals = entries.whereType<Meal>().toList();
    final total = NutritionSummary.sum([
      for (final m in meals)
        for (final i in m.ingredients) i.nutrition,
    ]);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(Space.xs, 0, Space.xs, Space.s),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    day.isToday ? tr('Dnes') : Fmt.fullDate(day),
                    style: context.text.title3,
                  ),
                ),
              ),
              if (total[Nutrient.kcal] != null)
                Text(
                  nutrientSum(total),
                  style: context.text.footnote,
                ),
            ],
          ),
        ),
        AppListGroup(
          indent: 74,
          children: [
            for (final e in sorted) e is Meal ? MealTile(e) : SymptomTile(e as SymptomEntry),
          ],
        ),
      ],
    );
  }

  static String nutrientSum(NutritionSummary n) =>
      '${n.isPartial(Nutrient.kcal) ? 'min. ' : ''}${Fmt.number(n[Nutrient.kcal], decimals: 0)} kcal';
}
