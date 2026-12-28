import 'package:fl_chart/fl_chart.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/navigation.dart';
import '../../../../core/l10n/tr.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../food_diary/domain/meal.dart';
import '../../../symptoms/domain/symptom.dart';
import '../../../symptoms/presentation/symptom_editor.dart';

/// Meals and symptoms of one day on a common time axis.
class DayCourseChart extends StatelessWidget {
  const DayCourseChart({
    required this.day,
    required this.meals,
    required this.symptoms,
    super.key,
  });

  final DateTime day;
  final List<Meal> meals;
  final List<SymptomEntry> symptoms;

  /// Meals sit on their own lane below the intensity scale.
  static const _mealLane = -1.4;

  static double _hour(DateTime d) => d.hour + d.minute / 60;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final style = context.text.caption.copyWith(fontWeight: FontWeight.w400).tabular;
    // fl_chart expects ascending x values.
    final sortedMeals = [...meals]..sort((a, b) => a.consumedAt.compareTo(b.consumedAt));
    final sortedSymptoms = [...symptoms]..sort((a, b) => a.startedAt.compareTo(b.startedAt));

    LineChartBarData dots(List<FlSpot> spots, Color color, {required bool square}) =>
        LineChartBarData(
          spots: spots,
          barWidth: 0,
          color: Colors.transparent,
          dotData: FlDotData(
            getDotPainter: (_, _, _, _) => square
                ? FlDotSquarePainter(size: 10, color: color, strokeWidth: 2, strokeColor: c.surface)
                : FlDotCirclePainter(
                    radius: 6,
                    color: color,
                    strokeWidth: 2,
                    strokeColor: c.surface,
                  ),
          ),
        );

    String describe(LineBarSpot s) {
      if (s.barIndex == 0) {
        final m = sortedMeals[s.spotIndex];
        return '${Fmt.time(m.consumedAt)}  ${m.name}';
      }
      final e = sortedSymptoms[s.spotIndex];
      return '${Fmt.time(e.startedAt)}  ${e.typeName}: ${e.intensity} / 10';
    }

    return AppChartContainer(
      title: tr('Priebeh dňa'),
      height: 200,
      isEmpty: meals.isEmpty && symptoms.isEmpty,
      emptyMessage: tr('Keď pridáš jedlo alebo symptóm, uvidíš ich tu na jednej časovej osi.'),
      legend: [
        LegendItem(tr('Intenzita symptómu'), c.series[1]),
        LegendItem(tr('Jedlo'), c.series[0]),
      ],
      table: ChartTable(
        columns: [tr('Čas'), tr('Záznam'), tr('Intenzita')],
        rows: [
          for (final (_, row) in [
            for (final m in sortedMeals) (m.consumedAt, [Fmt.time(m.consumedAt), m.name, '–']),
            for (final s in sortedSymptoms)
              (s.startedAt, [Fmt.time(s.startedAt), s.typeName, '${s.intensity}']),
          ]..sort((a, b) => a.$1.compareTo(b.$1)))
            row,
        ],
      ),
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: 24,
          minY: -2.4,
          maxY: 10.6,
          borderData: FlBorderData(show: false),
          gridData: FlGridData(
            drawVerticalLine: false,
            horizontalInterval: 1,
            checkToShowHorizontalLine: (v) => v == 0 || v == 5 || v == 10,
            getDrawingHorizontalLine: (_) => FlLine(color: c.gridline, strokeWidth: 1),
          ),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                interval: 1,
                getTitlesWidget: (v, meta) => v == 0 || v == 5 || v == 10
                    ? SideTitleWidget(meta: meta, child: Text('${v.round()}', style: style))
                    : const SizedBox.shrink(),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 26,
                interval: 4,
                getTitlesWidget: (v, meta) => SideTitleWidget(
                  meta: meta,
                  child: Text('${v.round()}:00', style: style),
                ),
              ),
            ),
          ),
          extraLinesData: ExtraLinesData(
            verticalLines: [
              for (final m in sortedMeals)
                VerticalLine(
                  x: _hour(m.consumedAt),
                  color: c.series[0].withValues(alpha: 0.25),
                  strokeWidth: 1,
                ),
            ],
          ),
          lineTouchData: LineTouchData(
            touchSpotThreshold: 18,
            distanceCalculator: (touch, spot) => (touch - spot).distance,
            mouseCursorResolver: (_, r) => (r?.lineBarSpots?.isNotEmpty ?? false)
                ? SystemMouseCursors.click
                : SystemMouseCursors.basic,
            touchCallback: (event, response) {
              final spots = response?.lineBarSpots;
              if (event is! FlTapUpEvent || spots == null || spots.isEmpty) return;
              final s = spots.first;
              if (s.barIndex == 0) {
                context.push(Routes.meal(sortedMeals[s.spotIndex].id));
              } else {
                showSymptomEditor(context, entry: sortedSymptoms[s.spotIndex]);
              }
            },
            getTouchedSpotIndicator: (_, indexes) => [
              for (final _ in indexes)
                const TouchedSpotIndicatorData(FlLine(strokeWidth: 0), FlDotData()),
            ],
            touchTooltipData: LineTouchTooltipData(
              getTooltipColor: (_) => c.label,
              tooltipBorderRadius: BorderRadius.circular(Radii.s),
              fitInsideHorizontally: true,
              fitInsideVertically: true,
              maxContentWidth: 240,
              getTooltipItems: (spots) => [
                for (final s in spots)
                  LineTooltipItem(describe(s), context.text.caption.colored(c.background)),
              ],
            ),
          ),
          lineBarsData: [
            dots(
              [for (final m in sortedMeals) FlSpot(_hour(m.consumedAt), _mealLane)],
              c.series[0],
              square: true,
            ),
            dots(
              [
                for (final s in sortedSymptoms)
                  FlSpot(_hour(s.startedAt), s.intensity.toDouble()),
              ],
              c.series[1],
              square: false,
            ),
          ],
        ),
      ),
    );
  }
}
