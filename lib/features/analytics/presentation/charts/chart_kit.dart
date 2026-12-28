import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/widgets.dart';

/// One category on the x axis. A null value means "no record", not zero.
class ChartPoint {
  const ChartPoint({
    required this.label,
    required this.value,
    this.compare,
    this.tooltip = '',
    this.color,
  });

  final String label;
  final double? value;

  /// Same position in the comparison period.
  final double? compare;
  final String tooltip;
  final Color? color;
}

FlGridData _grid(BuildContext context, double interval) => FlGridData(
      drawVerticalLine: false,
      horizontalInterval: interval,
      getDrawingHorizontalLine: (_) =>
          FlLine(color: context.colors.gridline, strokeWidth: 1),
    );

const _axisWidth = 42.0;

/// Round axis step giving at most five gridlines.
double niceInterval(double maxY) {
  if (maxY <= 0) return 1;
  final raw = maxY / 4;
  final magnitude = pow(10, (log(raw) / ln10).floor()).toDouble();
  for (final step in const [1.0, 2.0, 5.0, 10.0]) {
    if (raw <= step * magnitude) return step * magnitude;
  }
  return 10 * magnitude;
}

FlTitlesData _titles(
  BuildContext context, {
  required List<String> labels,
  required double width,
  required double interval,
  required String Function(double) formatY,
  double minLabelWidth = 34,
}) {
  final style = context.text.caption.copyWith(fontWeight: FontWeight.w400).tabular;
  final every = max(1, (labels.length * minLabelWidth / max(width - _axisWidth, 1)).ceil());
  return FlTitlesData(
    topTitles: const AxisTitles(),
    rightTitles: const AxisTitles(),
    leftTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        reservedSize: _axisWidth,
        interval: interval,
        getTitlesWidget: (value, meta) => SideTitleWidget(
          meta: meta,
          child: Text(formatY(value), style: style, softWrap: false),
        ),
      ),
    ),
    bottomTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        reservedSize: 26,
        interval: 1,
        getTitlesWidget: (value, meta) {
          final i = value.round();
          if (i < 0 || i >= labels.length || i % every != 0 || (value - i).abs() > 0.01) {
            return const SizedBox.shrink();
          }
          return SideTitleWidget(meta: meta, child: Text(labels[i], style: style));
        },
      ),
    ),
  );
}

/// Columns with rounded tops; the whole column height reacts to the pointer.
class AppBarChart extends StatelessWidget {
  const AppBarChart({
    required this.points,
    this.maxY,
    this.onTap,
    this.formatY,
    this.minLabelWidth = 34,
    super.key,
  });

  final List<ChartPoint> points;
  final double? maxY;
  final ValueChanged<int>? onTap;
  final String Function(double)? formatY;
  final double minLabelWidth;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final compare = points.any((p) => p.compare != null);
    final highest = points.fold(0.0, (m, p) => max(m, max(p.value ?? 0, p.compare ?? 0)));
    final interval = maxY == null ? max(1.0, niceInterval(highest)) : niceInterval(maxY!);
    final top = maxY ?? (highest / interval).ceil().clamp(1, 1 << 20) * interval;
    return LayoutBuilder(
      builder: (context, constraints) {
        final slot = (constraints.maxWidth - _axisWidth) / max(points.length, 1);
        final width = (compare ? (slot * 0.72 - 2) / 2 : slot * 0.66).clamp(2.0, 24.0);
        BarChartRodData rod(double? value, Color color) => BarChartRodData(
              toY: value ?? 0,
              width: width,
              color: value == null ? Colors.transparent : color,
              borderRadius: BorderRadius.vertical(top: Radius.circular(min(4, width / 2))),
            );
        return BarChart(
          duration: Motion.normal,
          BarChartData(
            maxY: top,
            minY: 0,
            alignment: BarChartAlignment.spaceAround,
            gridData: _grid(context, interval),
            borderData: FlBorderData(
              border: Border(bottom: BorderSide(color: context.colors.label3.withValues(alpha: 0.5), width: 1)),
            ),
            titlesData: _titles(
              context,
              labels: [for (final p in points) p.label],
              width: constraints.maxWidth,
              interval: interval,
              formatY: formatY ?? (v) => Fmt.number(v),
              minLabelWidth: minLabelWidth,
            ),
            barTouchData: BarTouchData(
              allowTouchBarBackDraw: true,
              mouseCursorResolver: (_, response) => response?.spot != null && onTap != null
                  ? SystemMouseCursors.click
                  : SystemMouseCursors.basic,
              touchCallback: (event, response) {
                final i = response?.spot?.touchedBarGroupIndex;
                if (event is FlTapUpEvent && i != null) onTap?.call(i);
              },
              touchTooltipData: BarTouchTooltipData(
                getTooltipColor: (_) => c.label,
                tooltipBorderRadius: BorderRadius.circular(Radii.s),
                fitInsideHorizontally: true,
                fitInsideVertically: true,
                maxContentWidth: 220,
                getTooltipItem: (_, i, _, _) => points[i].tooltip.isEmpty
                    ? null
                    : BarTooltipItem(
                        points[i].tooltip,
                        context.text.caption.colored(c.background),
                      ),
              ),
            ),
            barGroups: [
              for (final (i, p) in points.indexed)
                BarChartGroupData(
                  x: i,
                  barsSpace: 2,
                  barRods: [
                    rod(p.value, p.color ?? c.series[0]),
                    if (compare) rod(p.compare, c.series[1]),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}

/// Line with gaps where there is no record, optionally with a second period.
class AppLineChart extends StatelessWidget {
  const AppLineChart({
    required this.points,
    required this.maxY,
    this.interval,
    this.onTap,
    this.formatY,
    this.minLabelWidth = 46,
    super.key,
  });

  final List<ChartPoint> points;
  final double maxY;
  final double? interval;
  final ValueChanged<int>? onTap;
  final String Function(double)? formatY;
  final double minLabelWidth;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final step = interval ?? niceInterval(maxY);
    final dense = points.length > 45;
    LineChartBarData line(double? Function(ChartPoint) value, Color color) => LineChartBarData(
          spots: [
            for (final (i, p) in points.indexed)
              value(p) == null ? FlSpot.nullSpot : FlSpot(i.toDouble(), value(p)!),
          ],
          color: color,
          barWidth: 2,
          isStrokeCapRound: true,
          isStrokeJoinRound: true,
          dotData: FlDotData(
            getDotPainter: (_, _, _, _) => FlDotCirclePainter(
              radius: dense ? 2.5 : 4,
              color: color,
              strokeWidth: dense ? 0 : 2,
              strokeColor: c.surface,
            ),
          ),
        );
    final hasCompare = points.any((p) => p.compare != null);
    return LayoutBuilder(
      builder: (context, constraints) => LineChart(
        duration: Motion.normal,
        LineChartData(
          minX: -0.4,
          maxX: points.length - 0.6,
          minY: 0,
          maxY: maxY,
          gridData: _grid(context, step),
          borderData: FlBorderData(
              border: Border(bottom: BorderSide(color: context.colors.label3.withValues(alpha: 0.5), width: 1)),
            ),
          titlesData: _titles(
            context,
            labels: [for (final p in points) p.label],
            width: constraints.maxWidth,
            interval: step,
            formatY: formatY ?? (v) => Fmt.number(v),
            minLabelWidth: minLabelWidth,
          ),
          lineTouchData: LineTouchData(
            touchSpotThreshold: 24,
            mouseCursorResolver: (_, response) =>
                (response?.lineBarSpots?.isNotEmpty ?? false) && onTap != null
                    ? SystemMouseCursors.click
                    : SystemMouseCursors.basic,
            touchCallback: (event, response) {
              final spots = response?.lineBarSpots;
              if (event is FlTapUpEvent && spots != null && spots.isNotEmpty) {
                onTap?.call(spots.first.x.round());
              }
            },
            getTouchedSpotIndicator: (_, indexes) => [
              for (final _ in indexes)
                TouchedSpotIndicatorData(
                  FlLine(color: c.label3, strokeWidth: 1),
                  const FlDotData(),
                ),
            ],
            touchTooltipData: LineTouchTooltipData(
              getTooltipColor: (_) => c.label,
              tooltipBorderRadius: BorderRadius.circular(Radii.s),
              fitInsideHorizontally: true,
              fitInsideVertically: true,
              maxContentWidth: 220,
              getTooltipItems: (spots) => [
                for (final (i, s) in spots.indexed)
                  i == 0
                      ? LineTooltipItem(
                          points[s.x.round()].tooltip,
                          context.text.caption.colored(c.background),
                        )
                      : null,
              ],
            ),
          ),
          lineBarsData: [
            if (hasCompare) line((p) => p.compare, c.series[1]),
            line((p) => p.value, c.series[0]),
          ],
        ),
      ),
    );
  }
}

/// Labelled horizontal bar; the value is always written next to it.
class HorizontalBar extends StatelessWidget {
  const HorizontalBar({
    required this.share,
    required this.color,
    required this.value,
    this.valueWidth = 78,
    super.key,
  });

  /// 0–1 of the longest bar.
  final double share;
  final Color color;
  final String value;
  final double valueWidth;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: share.clamp(0.0, 1.0),
                child: Container(
                  height: 10,
                  constraints: const BoxConstraints(minWidth: 2),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: const BorderRadius.horizontal(right: Radius.circular(4)),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: Space.s),
          SizedBox(
            width: valueWidth,
            child: Text(value, style: context.text.caption.tabular, textAlign: TextAlign.right),
          ),
        ],
      );
}
