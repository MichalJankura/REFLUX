import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/extensions/date_time_x.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/food_enums.dart';
import '../domain/analytics_engine.dart';
import '../domain/analytics_models.dart';
import '../domain/meal_factor.dart';
import 'analytics_filters.dart';
import 'analytics_state.dart';
import 'charts/chart_kit.dart';
import 'events_sheet.dart';

String _records(int n) => plural(n, 'záznam', 'záznamy', 'záznamov');
String _meals(int n) => plural(n, 'jedlo', 'jedlá', 'jedál');

/// States how much data is behind a chart and warns when it is little.
class DataNote extends StatelessWidget {
  const DataNote({required this.observations, required this.what, this.extra, super.key});

  final int observations;

  /// Already pluralised count, for example "12 záznamov".
  final String what;
  final String? extra;

  @override
  Widget build(BuildContext context) {
    final level = EvidenceLevel.of(observations);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: Space.s,
          runSpacing: Space.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            EvidenceBadge(level),
            Text(tr('Podklad: {n}', {'n': what}), style: context.text.footnote),
          ],
        ),
        if (level == EvidenceLevel.insufficient || extra != null)
          Padding(
            padding: const EdgeInsets.only(top: Space.xs),
            child: Text(
              [
                if (level == EvidenceLevel.insufficient)
                  tr('Z takého malého počtu sa nedajú robiť závery.'),
                ?extra,
              ].join(' '),
              style: context.text.footnote,
            ),
          ),
      ],
    );
  }
}

class EvidenceBadge extends StatelessWidget {
  const EvidenceBadge(this.level, {super.key});

  final EvidenceLevel level;

  @override
  Widget build(BuildContext context) => AppBadge(
        level.label,
        tone: switch (level) {
          EvidenceLevel.insufficient => BadgeTone.warning,
          EvidenceLevel.limited => BadgeTone.neutral,
          EvidenceLevel.fair => BadgeTone.info,
        },
        icon: switch (level) {
          EvidenceLevel.insufficient => Icons.warning_amber_rounded,
          EvidenceLevel.limited => Icons.info_outline_rounded,
          EvidenceLevel.fair => Icons.stacked_bar_chart_rounded,
        },
      );
}

/// 1. Average intensity by hour of the day.
class HourlyChart extends StatelessWidget {
  const HourlyChart(this.engine, this.view, {super.key});

  final AnalyticsEngine engine;
  final AnalyticsView view;

  @override
  Widget build(BuildContext context) {
    final data = engine.hourly(view.filter);
    final total = data.fold(0, (s, p) => s + p.count);
    String hours(int h) => '$h:00 – ${h + 1}:00';
    return AppChartContainer(
      title: tr('Intenzita počas dňa'),
      subtitle: tr('Priemerná intenzita podľa hodiny, keď ťažkosti začali'),
      isEmpty: total == 0,
      note: DataNote(observations: total, what: _records(total)),
      table: ChartTable(
        columns: [tr('Hodina'), tr('Priemer'), tr('Počet')],
        rows: [
          for (final p in data)
            if (p.count > 0) [hours(p.hour), Fmt.number(p.average), '${p.count}'],
        ],
      ),
      child: AppBarChart(
        maxY: 10,
        points: [
          for (final p in data)
            ChartPoint(
              label: '${p.hour}',
              value: p.average,
              tooltip: p.count == 0
                  ? ''
                  : '${hours(p.hour)}\n${tr('priemer {v}', {'v': Fmt.number(p.average)})}, ${_records(p.count)}',
            ),
        ],
        minLabelWidth: 26,
        onTap: (i) => showEvents(
          context,
          title: hours(i),
          symptoms: data[i].entries,
        ),
      ),
    );
  }
}

/// 2. and 3. Development by day, optionally next to another period.
class TrendChart extends StatelessWidget {
  const TrendChart({
    required this.engine,
    required this.view,
    required this.title,
    required this.range,
    this.compare,
    super.key,
  });

  final AnalyticsEngine engine;
  final AnalyticsView view;
  final String title;
  final DateRange range;
  final DateRange? compare;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final days = engine.daily(view.filter.withRange(range));
    final other = compare == null
        ? const <IntensityPoint>[]
        : engine.daily(view.filter.withRange(compare!));
    final total = days.fold(0, (s, p) => s + p.count);
    final count = max(days.length, other.length);
    final isWeek = count <= 7;

    String describe(int i) {
      String part(IntensityPoint p) => p.count == 0
          ? '${Fmt.dayMonth(p.day!)}: ${tr('bez ťažkostí v zázname')}'
          : '${Fmt.dayMonth(p.day!)}: ${tr('priemer {a}, najviac {m}', {
                'a': Fmt.number(p.average),
                'm': p.maximum,
              })}';
      return [
        if (i < days.length) part(days[i]),
        if (i < other.length) part(other[i]),
      ].join('\n');
    }

    final points = [
      for (var i = 0; i < count; i++)
        ChartPoint(
          label: isWeek
              ? Fmt.weekdayShort((i < days.length ? days[i] : other[i]).day!)
              : i < days.length
                  ? Fmt.dayMonth(days[i].day!)
                  : '',
          value: i < days.length ? days[i].average : null,
          compare: i < other.length ? other[i].average : null,
          tooltip: describe(i),
        ),
    ];
    void open(int i) {
      final entries = [
        if (i < days.length) ...days[i].entries,
        if (i < other.length) ...other[i].entries,
      ];
      if (entries.isEmpty) return;
      showEvents(
        context,
        title: i < days.length ? Fmt.fullDate(days[i].day!) : Fmt.fullDate(other[i].day!),
        symptoms: entries,
      );
    }

    return AppChartContainer(
      title: title,
      subtitle: tr('Priemerná intenzita po dňoch, {r}', {'r': rangeLabel(range)}),
      isEmpty: total == 0 && other.every((p) => p.count == 0),
      legend: compare == null
          ? const []
          : [
              LegendItem(rangeLabel(range), c.series[0]),
              LegendItem(rangeLabel(compare!), c.series[1]),
            ],
      note: DataNote(
        observations: total,
        what: _records(total),
        extra: tr('Medzera znamená deň bez zaznamenaných ťažkostí.'),
      ),
      table: ChartTable(
        columns: [tr('Deň'), tr('Priemer'), tr('Najviac'), tr('Počet')],
        rows: [
          for (final p in days)
            if (p.count > 0)
              [Fmt.dayMonth(p.day!), Fmt.number(p.average), '${p.maximum}', '${p.count}'],
        ],
      ),
      child: isWeek
          ? AppBarChart(points: points, maxY: 10, onTap: open)
          : AppLineChart(points: points, maxY: 10, onTap: open),
    );
  }
}

/// 4. Most frequent symptoms.
class FrequencyChart extends StatelessWidget {
  const FrequencyChart(this.engine, this.view, {super.key});

  final AnalyticsEngine engine;
  final AnalyticsView view;

  @override
  Widget build(BuildContext context) {
    final data = engine.frequency(view.filter);
    final total = data.fold(0, (s, f) => s + f.count);
    return AppChartContainer(
      title: tr('Najčastejšie symptómy'),
      subtitle: tr('Počet záznamov a priemerná intenzita'),
      height: null,
      isEmpty: data.isEmpty,
      note: DataNote(observations: total, what: _records(total)),
      table: ChartTable(
        columns: [tr('Symptóm'), tr('Počet'), tr('Priemer')],
        rows: [for (final f in data) [f.name, '${f.count}', Fmt.number(f.average)]],
      ),
      child: Column(
        children: [
          for (final f in data)
            _BarRow(
              label: f.name,
              onTap: () => showEvents(
                context,
                title: f.name,
                symptoms: f.entries.reversed.toList(),
              ),
              bars: [
                HorizontalBar(
                  share: f.count / data.first.count,
                  color: context.colors.series[0],
                  value: '${f.count}×  ø ${Fmt.number(f.average)}',
                  valueWidth: 88,
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _BarRow extends StatelessWidget {
  const _BarRow({required this.label, required this.bars, this.onTap, this.trailing, this.detail});

  final String label;
  final String? detail;
  final List<Widget> bars;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Pressable(
        onPressed: onTap,
        radius: Radii.s,
        scale: 1,
        builder: (context, {required hovered, required pressed}) => Container(
          padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 6),
          decoration: BoxDecoration(
            color: hovered && onTap != null ? context.colors.fill : Colors.transparent,
            borderRadius: BorderRadius.circular(Radii.s),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text(label, style: context.text.callout)),
                  ?trailing,
                ],
              ),
              const SizedBox(height: 4),
              for (final (i, bar) in bars.indexed) ...[
                if (i > 0) const SizedBox(height: 2),
                bar,
              ],
              if (detail != null) ...[
                const SizedBox(height: 2),
                Text(detail!, style: context.text.footnote),
              ],
            ],
          ),
        ),
      );
}

/// 5. How often one symptom occurs over time.
class SymptomFrequencyChart extends StatefulWidget {
  const SymptomFrequencyChart(this.engine, this.view, {super.key});

  final AnalyticsEngine engine;
  final AnalyticsView view;

  @override
  State<SymptomFrequencyChart> createState() => _SymptomFrequencyChartState();
}

class _SymptomFrequencyChartState extends State<SymptomFrequencyChart> {
  String? _typeId;

  @override
  Widget build(BuildContext context) {
    final f = widget.view.filter;
    final types = widget.engine.frequency(f);
    final selected = types.where((t) => t.typeId == _typeId).firstOrNull ?? types.firstOrNull;
    final daily = widget.view.days <= 14;
    final buckets = selected == null
        ? const <(DateTime, List<IntensityPoint>)>[]
        : _buckets(selected.typeId, daily);
    int count(List<IntensityPoint> points) => points.fold(0, (s, p) => s + p.count);
    return AppChartContainer(
      title: tr('Výskyt konkrétneho symptómu'),
      subtitle: daily ? tr('Počet záznamov po dňoch') : tr('Počet záznamov po týždňoch'),
      isEmpty: selected == null,
      header: selected == null
          ? null
          : Wrap(
              spacing: Space.s,
              runSpacing: Space.s,
              children: [
                for (final t in types)
                  AppChip(
                    label: t.name,
                    selected: t.typeId == selected.typeId,
                    onTap: () => setState(() => _typeId = t.typeId),
                  ),
              ],
            ),
      note: DataNote(observations: selected?.count ?? 0, what: _records(selected?.count ?? 0)),
      table: ChartTable(
        columns: [daily ? tr('Deň') : tr('Týždeň od'), tr('Počet')],
        rows: [
          for (final (start, points) in buckets) [Fmt.dayMonth(start), '${count(points)}'],
        ],
      ),
      child: AppBarChart(
        formatY: (v) => Fmt.number(v, decimals: 0),
        minLabelWidth: 44,
        points: [
          for (final (start, points) in buckets)
            ChartPoint(
              label: Fmt.dayMonth(start),
              value: count(points).toDouble(),
              tooltip:
                  '${daily ? '' : tr('Týždeň od ')}${Fmt.dayMonth(start)}\n${_records(count(points))}',
            ),
        ],
        onTap: (i) => showEvents(
          context,
          title: selected!.name,
          symptoms: [for (final p in buckets[i].$2) ...p.entries],
        ),
      ),
    );
  }

  List<(DateTime, List<IntensityPoint>)> _buckets(String typeId, bool daily) {
    final f = widget.view.filter;
    final days = widget.engine.daily(
      AnalyticsFilter(range: f.range, symptomTypeIds: {typeId}, factor: f.factor),
    );
    if (daily) return [for (final d in days) (d.day!, [d])];
    final weeks = <String, (DateTime, List<IntensityPoint>)>{};
    for (final d in days) {
      final start = d.day!.startOfWeek;
      weeks.putIfAbsent(start.dayKey, () => (start, [])).$2.add(d);
    }
    return weeks.values.toList();
  }
}

/// 6. Foods and properties after which symptoms were recorded more often.
class AssociationChart extends StatefulWidget {
  const AssociationChart(this.engine, this.view, {super.key});

  final AnalyticsEngine engine;
  final AnalyticsView view;

  @override
  State<AssociationChart> createState() => _AssociationChartState();
}

class _AssociationChartState extends State<AssociationChart> {
  bool _foods = false;
  bool _all = false;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    // Comparing "with" and "without" needs all meals, so the meal filter of
    // the page does not apply here.
    final filter = AnalyticsFilter(
      range: widget.view.range,
      symptomTypeIds: widget.view.symptomTypeIds,
    );
    final data = _foods
        ? widget.engine.foodAssociations(filter)
        : widget.engine.factorAssociations(filter);
    final visible = _all ? data : data.take(8).toList();
    final mealCount = data.isEmpty ? 0 : data.first.withFactor + data.first.others;
    return AppChartContainer(
      title: tr('Po čom sa ťažkosti objavili častejšie'),
      subtitle: tr('Podiel jedál, po ktorých do {h} h nasledovali ťažkosti',
          {'h': widget.engine.window.inHours}),
      height: null,
      isEmpty: data.isEmpty,
      emptyMessage: _foods
          ? tr('Potravina sa zobrazí, keď ju zješ aspoň trikrát v zvolenom období.')
          : null,
      header: AppSegmentedControl(
        segments: {false: tr('Vlastnosti jedál'), true: tr('Potraviny')},
        selected: _foods,
        onChanged: (v) => setState(() {
          _foods = v;
          _all = false;
        }),
      ),
      legend: [
        LegendItem(tr('S touto zložkou'), c.series[0]),
        LegendItem(tr('Ostatné jedlá'), c.series[1]),
      ],
      note: Text(
        tr('Podklad: {n}. Ide o súvis v čase, nie o dôkaz príčiny. Ťažkosti mohli mať aj iný '
            'dôvod a jedlo sa skladá z viacerých zložiek.', {'n': _meals(mealCount)}),
        style: context.text.footnote,
      ),
      table: ChartTable(
        columns: [tr('Zložka'), tr('S ňou'), tr('Ostatné'), tr('Údaje')],
        rows: [
          for (final a in data)
            [
              a.factor.label,
              '${a.withFactorFollowed}/${a.withFactor} (${Fmt.percent(a.rate)})',
              '${a.othersFollowed}/${a.others} (${Fmt.percent(a.otherRate)})',
              a.evidence.label,
            ],
        ],
      ),
      child: Column(
        children: [
          for (final a in visible)
            _BarRow(
              label: a.factor.label,
              trailing: EvidenceBadge(a.evidence),
              detail: tr('po {a} z {b}, pri ostatných po {x} z {y}', {
                'a': a.withFactorFollowed,
                'b': _meals(a.withFactor),
                'x': a.othersFollowed,
                'y': a.others,
              }),
              bars: [
                HorizontalBar(
                  share: a.rate,
                  color: c.series[0],
                  value: Fmt.percent(a.rate),
                  valueWidth: 44,
                ),
                HorizontalBar(
                  share: a.otherRate,
                  color: c.series[1],
                  value: Fmt.percent(a.otherRate),
                  valueWidth: 44,
                ),
              ],
              onTap: () => showEvents(
                context,
                title: a.factor.label,
                explanation: tr(
                    'Ťažkosti nasledovali po {a} z {b} jedál {p}. Pri ostatných to bolo {x} z {y}.', {
                  'a': a.withFactorFollowed,
                  'b': a.withFactor,
                  'p': a.factor.phrase,
                  'x': a.othersFollowed,
                  'y': a.others,
                }),
                meals: a.meals,
              ),
            ),
          if (data.length > 8)
            AppButton(
              label: _all ? tr('Zobraziť menej') : tr('Zobraziť všetky ({n})', {'n': data.length}),
              style: AppButtonStyle.plain,
              small: true,
              onPressed: () => setState(() => _all = !_all),
            ),
        ],
      ),
    );
  }
}

/// 7. Time between the last meal and the onset.
class OnsetChart extends StatelessWidget {
  const OnsetChart(this.engine, this.view, {super.key});

  final AnalyticsEngine engine;
  final AnalyticsView view;

  @override
  Widget build(BuildContext context) {
    final data = engine.onset(view.filter);
    final total = data.fold(0, (s, b) => s + b.links.length);
    String label(OnsetBucket b) => '${b.fromMinutes}–${b.toMinutes} min';
    return AppChartContainer(
      title: tr('Čas od jedla po ťažkosti'),
      subtitle: tr('Koľko minút po poslednom jedle ťažkosti začali'),
      isEmpty: total == 0,
      note: DataNote(
        observations: total,
        what: _records(total),
        extra: tr('Počíta sa posledné jedlo najviac {h} h pred ťažkosťami.',
            {'h': engine.window.inHours}),
      ),
      table: ChartTable(
        columns: [tr('Čas po jedle'), tr('Počet')],
        rows: [for (final b in data) [label(b), '${b.links.length}']],
      ),
      child: AppBarChart(
        formatY: (v) => Fmt.number(v, decimals: 0),
        minLabelWidth: 40,
        points: [
          for (final b in data)
            ChartPoint(
              label: '${b.fromMinutes}',
              value: b.links.length.toDouble(),
              tooltip: '${label(b)}\n${_records(b.links.length)}',
            ),
        ],
        onTap: (i) => showEvents(
          context,
          title: tr('{l} po jedle', {'l': label(data[i])}),
          links: data[i].links,
        ),
      ),
    );
  }
}

/// 8. Average nutrition of meals with and without symptoms afterwards.
class NutrientChart extends StatelessWidget {
  const NutrientChart(this.engine, this.view, {super.key});

  final AnalyticsEngine engine;
  final AnalyticsView view;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final data = [
      for (final n in engine.nutrients(view.filter))
        if (n.followed != null || n.others != null) n,
    ];
    final smaller = data.isEmpty
        ? 0
        : data.map((n) => min(n.followedCount, n.othersCount)).reduce(max);
    String value(double? v, NutrientComparison n) =>
        v == null ? '–' : '${Fmt.number(v, decimals: n.nutrient.decimals)} ${n.nutrient.unit}';
    return AppChartContainer(
      title: tr('Výživa jedál a ťažkosti'),
      subtitle: tr('Priemer na jedlo, každá živina má vlastnú mierku'),
      height: null,
      isEmpty: data.isEmpty,
      legend: [
        LegendItem(tr('Nasledovali ťažkosti'), c.series[0]),
        LegendItem(tr('Bez ťažkostí'), c.series[1]),
      ],
      note: DataNote(
        observations: smaller,
        what: _meals(smaller),
        extra: tr('Počíta sa menšia z oboch skupín. Jedlá s neznámou hodnotou sú vynechané.'),
      ),
      table: ChartTable(
        columns: [tr('Živina'), tr('S ťažkosťami'), tr('Bez ťažkostí')],
        rows: [
          for (final n in data)
            [
              n.nutrient.label,
              '${value(n.followed, n)} (${n.followedCount})',
              '${value(n.others, n)} (${n.othersCount})',
            ],
        ],
      ),
      child: ResponsiveGrid(
        minItemWidth: 260,
        maxColumns: 2,
        spacing: Space.s,
        children: [
          for (final n in data)
            () {
              final top = max(n.followed ?? 0, n.others ?? 0);
              return _BarRow(
                label: n.nutrient.label,
                bars: [
                  HorizontalBar(
                    share: top == 0 ? 0 : (n.followed ?? 0) / top,
                    color: c.series[0],
                    value: value(n.followed, n),
                  ),
                  HorizontalBar(
                    share: top == 0 ? 0 : (n.others ?? 0) / top,
                    color: c.series[1],
                    value: value(n.others, n),
                  ),
                ],
              );
            }(),
        ],
      ),
    );
  }
}

enum _MonthlyMeasure { perDay, intensity, days }

/// 9. The last six months side by side.
class MonthlyChart extends ConsumerStatefulWidget {
  const MonthlyChart(this.engine, this.view, {super.key});

  final AnalyticsEngine engine;
  final AnalyticsView view;

  @override
  ConsumerState<MonthlyChart> createState() => _MonthlyChartState();
}

class _MonthlyChartState extends ConsumerState<MonthlyChart> {
  _MonthlyMeasure _measure = _MonthlyMeasure.perDay;

  @override
  Widget build(BuildContext context) {
    final data = widget.engine.monthly(widget.view.filter);
    double? value(PeriodStats s) => s.loggedDays == 0
        ? null
        : switch (_measure) {
            // Per logged day, so months with fewer records stay comparable.
            _MonthlyMeasure.perDay => s.symptomsPerLoggedDay,
            _MonthlyMeasure.intensity => s.averageIntensity ?? 0,
            _MonthlyMeasure.days => s.symptomDays / s.loggedDays,
          };
    String format(double v) =>
        _measure == _MonthlyMeasure.days ? Fmt.percent(v) : Fmt.number(v, decimals: 2);
    final logged = data.where((s) => s.loggedDays > 0).length;
    return AppChartContainer(
      title: tr('Porovnanie mesiacov'),
      subtitle: switch (_measure) {
        _MonthlyMeasure.perDay => tr('Priemerný počet symptómov na deň so záznamom'),
        _MonthlyMeasure.intensity => tr('Priemerná intenzita symptómov'),
        _MonthlyMeasure.days => tr('Podiel dní s ťažkosťami zo všetkých dní so záznamom'),
      },
      isEmpty: logged == 0,
      header: AppSegmentedControl(
        segments: {
          _MonthlyMeasure.perDay: tr('Výskyt'),
          _MonthlyMeasure.intensity: tr('Intenzita'),
          _MonthlyMeasure.days: tr('Dni'),
        },
        selected: _measure,
        onChanged: (m) => setState(() => _measure = m),
      ),
      note: Text(
        logged < 2
            ? tr('Na porovnanie treba záznamy aspoň z dvoch mesiacov.')
            : tr('Prebiehajúci mesiac ešte nie je úplný. Ťuknutím na mesiac ho otvoríš.'),
        style: context.text.footnote,
      ),
      table: ChartTable(
        columns: [tr('Mesiac'), tr('Symptómy'), tr('Dni so záznamom'), tr('Intenzita')],
        rows: [
          for (final s in data)
            [
              Fmt.monthShort(s.range.from),
              '${s.symptomCount}',
              '${s.loggedDays}',
              Fmt.number(s.averageIntensity),
            ],
        ],
      ),
      child: AppBarChart(
        maxY: switch (_measure) {
          _MonthlyMeasure.intensity => 10,
          _MonthlyMeasure.days => 1,
          _ => null,
        },
        formatY: _measure == _MonthlyMeasure.days ? Fmt.percent : null,
        points: [
          for (final s in data)
            ChartPoint(
              label: Fmt.monthShort(s.range.from),
              value: value(s),
              tooltip: value(s) == null
                  ? ''
                  : '${Fmt.month(s.range.from)}\n${format(value(s)!)}, ${tr('dní so záznamom: {n}', {
                          'n': s.loggedDays,
                        })}',
            ),
        ],
        onTap: (i) => ref
            .read(analyticsViewProvider.notifier)
            .setMonth(data[i].range.from),
      ),
    );
  }
}

/// 10. How the share of meals followed by symptoms changes for one factor.
class ToleranceChart extends StatefulWidget {
  const ToleranceChart(this.engine, this.view, {super.key});

  final AnalyticsEngine engine;
  final AnalyticsView view;

  @override
  State<ToleranceChart> createState() => _ToleranceChartState();
}

class _ToleranceChartState extends State<ToleranceChart> {
  MealFactor? _picked;

  /// A single week says nothing about development.
  static const _minDays = 56;

  @override
  Widget build(BuildContext context) {
    final factor =
        widget.view.factor ?? _picked ?? MealFactor.forTrait(FoodTrait.acidic);
    final range = widget.view.days >= _minDays
        ? widget.view.range
        : DateRange(widget.view.range.to.addDays(-_minDays), widget.view.range.to);
    final data = widget.engine.tolerance(
      factor,
      AnalyticsFilter(range: range, symptomTypeIds: widget.view.symptomTypeIds),
    );
    final total = data.fold(0, (s, p) => s + p.meals.length);
    return AppChartContainer(
      title: tr('Tolerancia v čase'),
      subtitle: tr('{f}: podiel jedál s následnými ťažkosťami po týždňoch', {'f': factor.label}),
      isEmpty: total == 0,
      emptyMessage: tr('V tomto období nie je žiadne jedlo {p}.', {'p': factor.phrase}),
      header: AppButton(
        label: tr('Zmeniť potravinu alebo vlastnosť'),
        icon: Icons.swap_horiz_rounded,
        style: AppButtonStyle.secondary,
        small: true,
        onPressed: widget.view.factor != null
            ? null
            : () async {
                final f = await showFactorPicker(context);
                if (f != null && mounted) setState(() => _picked = f);
              },
      ),
      note: DataNote(
        observations: total,
        what: _meals(total),
        extra: tr('Obdobie {r}. Týždeň s jedným či dvoma jedlami veľa nepovie.',
            {'r': rangeLabel(range)}),
      ),
      table: ChartTable(
        columns: [tr('Týždeň od'), tr('Jedlá'), tr('S ťažkosťami'), tr('Podiel')],
        rows: [
          for (final p in data)
            [
              Fmt.dayMonth(p.weekStart),
              '${p.meals.length}',
              '${p.followed}',
              p.rate == null ? '–' : Fmt.percent(p.rate!),
            ],
        ],
      ),
      child: AppLineChart(
        maxY: 1,
        interval: 0.25,
        formatY: Fmt.percent,
        minLabelWidth: 46,
        points: [
          for (final p in data)
            ChartPoint(
              label: Fmt.dayMonth(p.weekStart),
              value: p.rate,
              tooltip: tr('Týždeň od {d}\n{a} z {b}', {
                'd': Fmt.dayMonth(p.weekStart),
                'a': p.followed,
                'b': _meals(p.meals.length),
              }),
            ),
        ],
        onTap: (i) => showEvents(
          context,
          title: tr('Týždeň od {d}', {'d': Fmt.dayMonth(data[i].weekStart)}),
          explanation: tr('{f}: ťažkosti nasledovali po {a} z {b}.', {
            'f': factor.label,
            'a': data[i].followed,
            'b': _meals(data[i].meals.length),
          }),
          allMeals: data[i].meals,
        ),
      ),
    );
  }
}
