import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../core/extensions/date_time_x.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/widgets/food_picker.dart';
import '../../symptoms/domain/symptom.dart';
import '../domain/analytics_models.dart';
import '../domain/meal_factor.dart';
import 'analytics_state.dart';

String rangeLabel(DateRange r) {
  final last = r.to.addDays(-1);
  if (r.from.isSameDay(last)) return Fmt.fullDate(r.from);
  final isMonth = r.from.day == 1 && r.to == DateTime(r.from.year, r.from.month + 1);
  return isMonth ? Fmt.month(r.from) : '${Fmt.dayMonth(r.from)} – ${Fmt.date(last)}';
}

/// Period, filters and comparison in one place above all charts.
class AnalyticsFilterBar extends ConsumerWidget {
  const AnalyticsFilterBar({super.key});

  Future<void> _pickCustom(BuildContext context, WidgetRef ref) async {
    final view = ref.read(analyticsViewProvider);
    final from = await showAppDatePicker(
      context,
      title: tr('Od'),
      initial: view.range.from,
      withTime: false,
    );
    if (from == null || !context.mounted) return;
    final today = DateTime.now().startOfDay;
    final last = view.range.to.addDays(-1);
    final to = await showAppDatePicker(
      context,
      title: tr('Do'),
      initial: last.isBefore(from) || last.isAfter(today) ? today : last,
      withTime: false,
    );
    if (to == null) return;
    if (to.isBefore(from)) {
      showAppMessage(tr('Koniec obdobia musí byť po jeho začiatku.'));
      return;
    }
    if (from.daysUntil(to) > 731) {
      showAppMessage(tr('Vyber obdobie najviac dva roky.'));
      return;
    }
    ref.read(analyticsViewProvider.notifier).setCustomRange(from, to);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(analyticsViewProvider);
    final notifier = ref.read(analyticsViewProvider.notifier);
    final types = ref.watch(symptomTypesProvider).value ?? const <SymptomType>[];
    final names = [
      for (final t in types)
        if (view.symptomTypeIds.contains(t.id)) t.name,
    ];
    final hasFilter = view.symptomTypeIds.isNotEmpty || view.factor != null;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppSegmentedControl(
            segments: {
              AnalyticsPeriod.day: tr('Deň'),
              AnalyticsPeriod.week: tr('Týždeň'),
              AnalyticsPeriod.month: tr('Mesiac'),
              AnalyticsPeriod.quarter: tr('3 mes.'),
              AnalyticsPeriod.custom: tr('Vlastné'),
            },
            selected: view.period,
            onChanged: (p) => p == AnalyticsPeriod.custom
                ? _pickCustom(context, ref)
                : notifier.setPeriod(p),
          ),
          const SizedBox(height: Space.s),
          Row(
            children: [
              AppIconButton(
                icon: Icons.chevron_left_rounded,
                tooltip: tr('Skoršie obdobie'),
                onPressed: () => notifier.shift(-1),
              ),
              Expanded(
                child: Text(
                  rangeLabel(view.range),
                  style: context.text.headline,
                  textAlign: TextAlign.center,
                ),
              ),
              AppIconButton(
                icon: Icons.chevron_right_rounded,
                tooltip: tr('Neskoršie obdobie'),
                onPressed:
                    view.range.to.isAfter(DateTime.now()) ? null : () => notifier.shift(1),
              ),
            ],
          ),
          const SizedBox(height: Space.s),
          Wrap(
            spacing: Space.s,
            runSpacing: Space.s,
            children: [
              AppChip(
                icon: Icons.favorite_rounded,
                label: names.isEmpty ? tr('Všetky symptómy') : names.join(', '),
                selected: view.symptomTypeIds.isNotEmpty,
                onTap: () => showAppSheet<void>(context, (_) => const _SymptomFilterSheet()),
              ),
              AppChip(
                icon: Icons.restaurant_rounded,
                label: view.factor?.label ?? tr('Všetky jedlá'),
                selected: view.factor != null,
                onTap: () async {
                  final factor = await showFactorPicker(context);
                  if (factor != null) notifier.setFactor(factor);
                },
              ),
              AppChip(
                icon: Icons.compare_arrows_rounded,
                label: view.isComparing
                    ? tr('Porovnanie: {r}', {'r': rangeLabel(view.compareRange)})
                    : tr('Porovnať obdobia'),
                selected: view.isComparing,
                onTap: () => showAppSheet<void>(
                  context,
                  maxWidth: 440,
                  (_) => const _CompareSheet(),
                ),
              ),
              if (hasFilter)
                AppChip(
                  icon: Icons.close_rounded,
                  label: tr('Zrušiť filtre'),
                  onTap: notifier.clearFilters,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SymptomFilterSheet extends ConsumerWidget {
  const _SymptomFilterSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(analyticsViewProvider).symptomTypeIds;
    final notifier = ref.read(analyticsViewProvider.notifier);
    return AppBottomSheet(
      title: tr('Filter symptómov'),
      footer: AppButton(
        label: tr('Hotovo'),
        expand: true,
        onPressed: () => Navigator.pop(context),
      ),
      child: Wrap(
        spacing: Space.s,
        runSpacing: Space.s,
        children: [
          AppChip(
            label: tr('Všetky symptómy'),
            selected: selected.isEmpty,
            onTap: () => notifier.setSymptoms(const {}),
          ),
          for (final t in ref.watch(symptomTypesProvider).value ?? const <SymptomType>[])
            AppChip(
              label: t.name,
              selected: selected.contains(t.id),
              onTap: () => notifier.setSymptoms(
                selected.contains(t.id) ? ({...selected}..remove(t.id)) : {...selected, t.id},
              ),
            ),
        ],
      ),
    );
  }
}

/// Property of a meal, or one particular food.
Future<MealFactor?> showFactorPicker(BuildContext context) => showAppSheet<MealFactor>(
      context,
      (_) => Builder(
        builder: (context) => AppBottomSheet(
          title: tr('Vybrať jedlá'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppButton(
                label: tr('Konkrétna potravina'),
                icon: Icons.search_rounded,
                style: AppButtonStyle.tinted,
                onPressed: () async {
                  final food = (await showFoodPicker(context, allowFreeText: false))?.food;
                  if (food != null && context.mounted) {
                    Navigator.pop(context, MealFactor.forFood(food.id, food.name));
                  }
                },
              ),
              const SizedBox(height: Space.l),
              FieldLabel(tr('Podľa vlastnosti')),
              Wrap(
                spacing: Space.s,
                runSpacing: Space.s,
                children: [
                  for (final f in MealFactor.all)
                    AppChip(label: f.label, onTap: () => Navigator.pop(context, f)),
                ],
              ),
              const SizedBox(height: Space.l),
              Text(
                tr('Zobrazia sa len jedlá s touto vlastnosťou a ťažkosti, ktoré po nich nasledovali.'),
                style: context.text.footnote,
              ),
            ],
          ),
        ),
      ),
    );

class _CompareSheet extends ConsumerWidget {
  const _CompareSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(analyticsViewProvider);
    final notifier = ref.read(analyticsViewProvider.notifier);
    return AppBottomSheet(
      title: tr('Porovnať obdobia'),
      footer: AppButton(
        label: tr('Hotovo'),
        expand: true,
        onPressed: () => Navigator.pop(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(tr('Zobraziť porovnanie'), style: context.text.body)),
              AppSwitch(
                value: view.isComparing,
                label: tr('Zobraziť porovnanie'),
                onChanged: notifier.setComparing,
              ),
            ],
          ),
          if (view.isComparing) ...[
            const SizedBox(height: Space.l),
            Text(
              tr('Zvolené obdobie: {r}', {'r': rangeLabel(view.range)}),
              style: context.text.callout,
            ),
            Text(
              tr('Porovnáva sa s: {r}', {'r': rangeLabel(view.compareRange)}),
              style: context.text.callout,
            ),
            const SizedBox(height: Space.l),
            Wrap(
              spacing: Space.s,
              runSpacing: Space.s,
              children: [
                AppChip(
                  label: tr('Predchádzajúce obdobie'),
                  selected: view.customCompare == null,
                  onTap: () => notifier.setComparing(true),
                ),
                AppChip(
                  label: tr('Vybrať začiatok'),
                  icon: Icons.calendar_today_rounded,
                  selected: view.customCompare != null,
                  onTap: () async {
                    final start = await showAppDatePicker(
                      context,
                      title: tr('Začiatok porovnávaného obdobia'),
                      initial: view.compareRange.from,
                      withTime: false,
                    );
                    if (start != null) notifier.setCompareStart(start);
                  },
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
