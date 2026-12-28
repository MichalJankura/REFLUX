import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../core/extensions/date_time_x.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/analytics_engine.dart';
import '../domain/analytics_models.dart';
import 'analytics_charts.dart';
import 'analytics_filters.dart';
import 'analytics_state.dart';

class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final engine = ref.watch(analyticsEngineProvider);
    final view = ref.watch(analyticsViewProvider);
    final hasRecords = (ref.watch(mealsProvider).value?.isNotEmpty ?? false) ||
        (ref.watch(symptomsProvider).value?.isNotEmpty ?? false);
    return AppPage(
      title: tr('Analytika'),
      maxWidth: 1280,
      actions: [
        AppIconButton(
          icon: Icons.picture_as_pdf_rounded,
          tooltip: tr('Vytvoriť report'),
          onPressed: () => context.push(Routes.export),
        ),
      ],
      children: [
        if (engine.value case final e?)
          if (hasRecords) ...[
            const AnalyticsFilterBar(),
            _Overview(engine: e, view: view),
            ..._charts(e, view),
          ] else
            AppEmptyState(
              icon: Icons.insights_rounded,
              title: tr('Analytika čaká na prvé záznamy'),
              message: tr('Zapisuj jedlá a symptómy. Prvé prehľady uvidíš hneď, spoľahlivejšie '
                  'súvislosti po niekoľkých týždňoch.'),
              actionLabel: tr('Pridať jedlo'),
              onAction: () => context.push(Routes.mealEdit),
            )
        else
          AsyncView(value: engine, builder: (_) => const SizedBox.shrink()),
      ],
    );
  }

  List<Widget> _charts(AnalyticsEngine e, AnalyticsView view) {
    final now = DateTime.now();
    final rangeEnd = view.range.to.addDays(-1);
    // A period that is still running ends today for the week and month view.
    final last = rangeEnd.isAfter(now) ? now : rangeEnd;
    // Otherwise the chart would be almost empty every Monday.
    final week = view.period == AnalyticsPeriod.week
        ? view.range
        : DateRange(last.startOfDay.addDays(-6), last.startOfDay.addDays(1));
    final month = AnalyticsViewNotifier.rangeFor(AnalyticsPeriod.month, last);
    final needsRangeTrend =
        view.period == AnalyticsPeriod.quarter || view.period == AnalyticsPeriod.custom;

    DateRange? compareFor(AnalyticsPeriod period, DateRange fallback) => !view.isComparing
        ? null
        : view.period == period
            ? view.compareRange
            : fallback;

    return [
      if (needsRangeTrend)
        TrendChart(
          engine: e,
          view: view,
          title: tr('Vývoj v zvolenom období'),
          range: view.range,
          compare: view.isComparing ? view.compareRange : null,
        ),
      ResponsiveGrid(
        minItemWidth: 420,
        maxColumns: 2,
        children: [
          HourlyChart(e, view),
          TrendChart(
            engine: e,
            view: view,
            title: tr('Týždenný vývoj'),
            range: week,
            compare: compareFor(AnalyticsPeriod.week, AnalyticsEngine.previous(week)),
          ),
          TrendChart(
            engine: e,
            view: view,
            title: tr('Mesačný vývoj'),
            range: month,
            compare: compareFor(
              AnalyticsPeriod.month,
              DateRange(DateTime(month.from.year, month.from.month - 1), month.from),
            ),
          ),
          MonthlyChart(e, view),
        ],
      ),
      AssociationChart(e, view),
      ResponsiveGrid(
        minItemWidth: 420,
        maxColumns: 2,
        children: [
          FrequencyChart(e, view),
          SymptomFrequencyChart(e, view),
          OnsetChart(e, view),
          ToleranceChart(e, view),
        ],
      ),
      NutrientChart(e, view),
      Builder(
        builder: (context) => Text(
          tr('Grafy ukazujú, čo sa dialo v rovnakom čase. Nedokazujú príčinu a nenahrádzajú '
              'vyšetrenie. Ťažkosti môžu súvisieť aj so stresom, spánkom, liekmi alebo inou chorobou.'),
          style: context.text.footnote,
        ),
      ),
    ];
  }
}

/// Key numbers with the size and quality of the data behind them.
class _Overview extends StatelessWidget {
  const _Overview({required this.engine, required this.view});

  final AnalyticsEngine engine;
  final AnalyticsView view;

  @override
  Widget build(BuildContext context) {
    final s = engine.stats(view.filter);
    final o = view.isComparing ? engine.stats(view.filter.withRange(view.compareRange)) : null;
    final today = DateTime.now().startOfDay.addDays(1);
    final end = view.range.to.isAfter(today) ? today : view.range.to;
    final elapsed = view.range.from.isBefore(end) ? view.range.from.daysUntil(end) : 0;
    final coverage = elapsed == 0 ? 0.0 : (s.loggedDays / elapsed).clamp(0.0, 1.0);

    Widget stat(String label, String value, String? other) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: context.text.footnote),
            const SizedBox(height: 2),
            Text(value, style: context.text.title1.tabular),
            if (other != null)
              Text(tr('predtým {v}', {'v': other}), style: context.text.footnote.tabular),
          ],
        );

    return AppSection(
      title: tr('Prehľad obdobia'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ResponsiveGrid(
            minItemWidth: 130,
            maxColumns: 5,
            children: [
              stat(tr('Symptómy'), '${s.symptomCount}', o == null ? null : '${o.symptomCount}'),
              stat(
                tr('Priemerná intenzita'),
                Fmt.number(s.averageIntensity),
                o == null ? null : Fmt.number(o.averageIntensity),
              ),
              stat(tr('Dni s ťažkosťami'), '${s.symptomDays}', o == null ? null : '${o.symptomDays}'),
              stat(tr('Dni bez ťažkostí'), '${s.calmDays}', o == null ? null : '${o.calmDays}'),
              stat(tr('Jedlá'), '${s.mealCount}', o == null ? null : '${o.mealCount}'),
            ],
          ),
          const SizedBox(height: Space.l),
          AppProgressBar(value: coverage),
          const SizedBox(height: Space.s),
          Text(
            coverage >= 0.7
                ? tr('Záznam máš z {a} z {b} dní. To je dobrý základ na porovnávanie.',
                    {'a': s.loggedDays, 'b': elapsed})
                : tr('Záznam máš z {a} z {b} dní. Pri chýbajúcich dňoch môžu byť prehľady skreslené.',
                    {'a': s.loggedDays, 'b': elapsed}),
            style: context.text.footnote,
          ),
        ],
      ),
    );
  }
}
