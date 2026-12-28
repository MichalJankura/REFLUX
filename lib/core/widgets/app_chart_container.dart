import 'package:material_ui/material_ui.dart';

import '../l10n/tr.dart';
import '../theme/app_metrics.dart';
import '../theme/app_theme.dart';
import '../theme/app_typography.dart';
import 'app_button.dart';
import 'app_card.dart';
import 'app_states.dart';

/// Values behind a chart, shown on request as a readable table.
class ChartTable {
  const ChartTable({required this.columns, required this.rows});

  final List<String> columns;
  final List<List<String>> rows;
}

class LegendItem {
  const LegendItem(this.label, this.color);

  final String label;
  final Color color;
}

/// Frame shared by all charts: title, legend, empty state, footnote and an
/// accessible table alternative.
class AppChartContainer extends StatefulWidget {
  const AppChartContainer({
    required this.title,
    required this.child,
    this.subtitle,
    this.legend = const [],
    this.table,
    this.note,
    this.height = 220,
    this.isEmpty = false,
    this.emptyMessage,
    this.header,
    super.key,
  });

  final String title;
  final String? subtitle;
  final Widget child;
  final List<LegendItem> legend;
  final ChartTable? table;

  /// Explains limits of the data under the chart.
  final Widget? note;

  /// Null lets the child size itself.
  final double? height;
  final bool isEmpty;
  final String? emptyMessage;
  final Widget? header;

  @override
  State<AppChartContainer> createState() => _AppChartContainerState();
}

class _AppChartContainerState extends State<AppChartContainer> {
  bool _showTable = false;

  @override
  Widget build(BuildContext context) {
    final w = widget;
    return AppSection(
      title: w.title,
      subtitle: w.subtitle,
      trailing: w.table == null || w.isEmpty
          ? null
          : AppIconButton(
              icon: _showTable ? Icons.bar_chart_rounded : Icons.table_rows_rounded,
              tooltip: _showTable ? tr('Zobraziť graf') : tr('Zobraziť ako tabuľku'),
              color: context.colors.label2,
              size: 18,
              onPressed: () => setState(() => _showTable = !_showTable),
            ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (w.header != null) ...[w.header!, const SizedBox(height: Space.m)],
          if (w.isEmpty)
            AppEmptyState(
              compact: true,
              icon: Icons.insights_rounded,
              title: tr('Zatiaľ bez údajov'),
              message: w.emptyMessage ??
                  tr('Vo vybranom období nie sú záznamy, ktoré by sa dali zobraziť.'),
            )
          else if (_showTable)
            _table(context)
          else ...[
            if (w.legend.length > 1) ...[
              Wrap(
                spacing: Space.l,
                runSpacing: Space.xs,
                children: [
                  for (final item in w.legend)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: item.color,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(child: Text(item.label, style: context.text.footnote)),
                      ],
                    ),
                ],
              ),
              const SizedBox(height: Space.m),
            ],
            if (w.height == null) w.child else SizedBox(
                height: w.height,
                // Room for the upper half of the topmost axis label.
                child: Padding(padding: const EdgeInsets.only(top: Space.s), child: w.child),
              ),
          ],
          if (w.note != null && !w.isEmpty) ...[
            const SizedBox(height: Space.m),
            w.note!,
          ],
        ],
      ),
    );
  }

  Widget _table(BuildContext context) {
    final table = widget.table!;
    TableRow row(List<String> cells, {bool header = false}) => TableRow(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: context.colors.separator, width: 0.7)),
          ),
          children: [
            for (final (i, cell) in cells.indexed)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 4),
                child: Text(
                  cell,
                  textAlign: i == 0 ? TextAlign.left : TextAlign.right,
                  style: header ? context.text.caption : context.text.footnote.tabular,
                ),
              ),
          ],
        );
    return ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 320),
      child: SingleChildScrollView(
        child: Table(
          columnWidths: const {0: FlexColumnWidth(1.6)},
          children: [row(table.columns, header: true), for (final r in table.rows) row(r)],
        ),
      ),
    );
  }
}
