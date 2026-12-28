import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/extensions/date_time_x.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../analytics/domain/analytics_models.dart';
import '../data/backup_service.dart';
import '../data/pdf_report.dart';
import '../domain/csv_exports.dart';
import 'export_controller.dart';

enum _Span { month, quarter, all, custom }

class ExportScreen extends ConsumerStatefulWidget {
  const ExportScreen({super.key});

  @override
  ConsumerState<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends ConsumerState<ExportScreen> {
  _Span _span = _Span.month;
  DateRange? _custom;
  bool _withName = true;
  bool _withNotes = true;
  bool _withList = true;

  /// Name of the running task, so only its button shows progress.
  String? _busy;

  Future<DateRange> _range() async {
    final tomorrow = DateTime.now().startOfDay.addDays(1);
    return switch (_span) {
      _Span.month => DateRange(tomorrow.addDays(-30), tomorrow),
      _Span.quarter => DateRange(tomorrow.addDays(-90), tomorrow),
      _Span.custom => _custom!,
      _Span.all => await ref.read(exportControllerProvider).fullRange(),
    };
  }

  Future<void> _run(String task, Future<bool> Function() action, String success) async {
    setState(() => _busy = task);
    await runWithFeedback(() async {
      if (await action()) showAppMessage(success);
    });
    if (mounted) setState(() => _busy = null);
  }

  Future<void> _pickCustom() async {
    final from = await showAppDatePicker(
      context,
      title: tr('Od'),
      initial: _custom?.from ?? DateTime.now().addDays(-30),
      withTime: false,
    );
    if (from == null || !mounted) return;
    final to = await showAppDatePicker(
      context,
      title: tr('Do'),
      initial: DateTime.now(),
      withTime: false,
    );
    if (to == null || !mounted) return;
    if (to.isBefore(from)) {
      showAppMessage(tr('Koniec obdobia musí byť po jeho začiatku.'));
      return;
    }
    setState(() {
      _span = _Span.custom;
      _custom = DateRange(from.startOfDay, to.startOfDay.addDays(1));
    });
  }

  Future<void> _import() async {
    final controller = ref.read(exportControllerProvider);
    setState(() => _busy = 'import');
    try {
      final backup = await controller.pickBackup();
      if (backup == null || !mounted) return;
      final mode = await showAppDialog<RestoreMode>(context, (_) => _RestoreDialog(backup));
      if (mode == null || !mounted) return;
      if (mode == RestoreMode.replace) {
        final sure = await confirmDialog(
          context,
          title: tr('Nahradiť všetky údaje?'),
          message: tr('Súčasný denník, recepty, plán aj fotografie sa vymažú a nahradia '
              'obsahom zálohy. Toto sa nedá vrátiť späť.'),
          confirmLabel: tr('Nahradiť'),
          destructive: true,
        );
        if (!sure) return;
      }
      await controller.restore(backup, mode);
      showAppMessage(tr('Záloha je obnovená.'));
    } catch (e) {
      showAppMessage(tr(userMessageFor(e)));
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  Widget _option(String label, bool value, ValueChanged<bool> onChanged) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Expanded(child: Text(label, style: context.text.callout)),
            AppSwitch(
              value: value,
              label: label,
              onChanged: (v) => setState(() => onChanged(v)),
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final controller = ref.read(exportControllerProvider);
    final hasDemo = (ref.watch(mealsProvider).value ?? const []).any((m) => m.isDemo);
    return AppPage(
      title: tr('Export a zálohy'),
      isDetail: true,
      fallbackRoute: Routes.settings,
      maxWidth: 760,
      children: [
        Text(
          tr('Súbory sa ukladajú tam, kam si vyberieš. Obsahujú zdravotné údaje a nie sú '
              'šifrované, preto s nimi zaobchádzaj ako s inými súkromnými dokumentmi.'),
          style: context.text.subhead,
        ),
        AppSection(
          title: tr('Obdobie'),
          subtitle: tr('Platí pre report aj tabuľky.'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppSegmentedControl(
                segments: {
                  _Span.month: tr('30 dní'),
                  _Span.quarter: tr('90 dní'),
                  _Span.all: tr('Všetko'),
                  _Span.custom: tr('Vlastné'),
                },
                selected: _span,
                onChanged: (s) =>
                    s == _Span.custom ? _pickCustom() : setState(() => _span = s),
              ),
              if (_span == _Span.custom && _custom != null)
                Padding(
                  padding: const EdgeInsets.only(top: Space.m),
                  child: Text(
                    '${Fmt.date(_custom!.from)} – ${Fmt.date(_custom!.to.addDays(-1))}',
                    style: context.text.callout,
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
        AppSection(
          title: tr('Report v PDF'),
          subtitle: tr('Prehľad ťažkostí, vývoja a súvislostí, vhodný aj na rozhovor s lekárom.'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _option(tr('Prezývka a vek'), _withName, (v) => _withName = v),
              _option(tr('Moje poznámky'), _withNotes, (v) => _withNotes = v),
              _option(tr('Zoznam všetkých záznamov'), _withList, (v) => _withList = v),
              if (hasDemo)
                Padding(
                  padding: const EdgeInsets.only(top: Space.s),
                  child: Text(
                    tr('V denníku sú ukážkové záznamy, report na ne upozorní.'),
                    style: context.text.footnote,
                  ),
                ),
              const SizedBox(height: Space.m),
              AppButton(
                label: tr('Vytvoriť PDF'),
                icon: Icons.picture_as_pdf_rounded,
                isLoading: _busy == 'pdf',
                onPressed: _busy != null
                    ? null
                    : () => _run(
                          'pdf',
                          () async => controller.saveReport(ReportOptions(
                            range: await _range(),
                            includeName: _withName,
                            includeNotes: _withNotes,
                            includeList: _withList,
                          )),
                          tr('Report je uložený.'),
                        ),
              ),
            ],
          ),
        ),
        AppSection(
          title: tr('Tabuľky CSV'),
          subtitle: tr('Otvoríš ich v Exceli alebo v Tabuľkách.'),
          child: Wrap(
            spacing: Space.s,
            runSpacing: Space.s,
            children: [
              for (final kind in CsvKind.values)
                AppButton(
                  label: kind.label,
                  icon: Icons.table_chart_rounded,
                  style: AppButtonStyle.tinted,
                  small: true,
                  isLoading: _busy == kind.name,
                  onPressed: _busy != null
                      ? null
                      : () => _run(
                            kind.name,
                            () async => controller.saveCsv(kind, await _range()),
                            tr('Tabuľka je uložená.'),
                          ),
                ),
            ],
          ),
        ),
        AppSection(
          title: tr('Úplná záloha'),
          subtitle: tr('Všetky záznamy, recepty, plán, nastavenia aj fotografie v jednom ZIP súbore.'),
          child: Wrap(
            spacing: Space.s,
            runSpacing: Space.s,
            children: [
              AppButton(
                label: tr('Vytvoriť zálohu'),
                icon: Icons.archive_rounded,
                isLoading: _busy == 'backup',
                onPressed: _busy != null
                    ? null
                    : () => _run('backup', controller.saveBackup, tr('Záloha je uložená.')),
              ),
              AppButton(
                label: tr('Obnoviť zo zálohy'),
                icon: Icons.unarchive_rounded,
                style: AppButtonStyle.secondary,
                isLoading: _busy == 'import',
                onPressed: _busy != null ? null : _import,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RestoreDialog extends StatelessWidget {
  const _RestoreDialog(this.backup);

  final ParsedBackup backup;

  @override
  Widget build(BuildContext context) => AppDialog(
        title: tr('Obnoviť zo zálohy'),
        maxWidth: 480,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              tr('Vytvorená: {d}', {'d': Fmt.dateTime(backup.createdAt)}),
              style: context.text.headline,
            ),
            const SizedBox(height: Space.xs),
            Text(
              tr('Jedlá: {m}, symptómy: {s}, plánované jedlá: {p}, fotografie: {f}', {
                'm': backup.count('meals'),
                's': backup.count('symptom_entries'),
                'p': backup.count('planned_meals'),
                'f': backup.photos.length,
              }),
              style: context.text.subhead,
            ),
            const SizedBox(height: Space.xl),
            AppButton(
              label: tr('Pridať chýbajúce záznamy'),
              onPressed: () => Navigator.pop(context, RestoreMode.merge),
            ),
            const SizedBox(height: Space.xs),
            Text(
              tr('Existujúce záznamy zostanú tak, ako sú teraz.'),
              style: context.text.footnote,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: Space.l),
            AppButton(
              label: tr('Nahradiť všetko zálohou'),
              style: AppButtonStyle.destructive,
              onPressed: () => Navigator.pop(context, RestoreMode.replace),
            ),
            const SizedBox(height: Space.s),
            AppButton(
              label: tr('Zrušiť'),
              style: AppButtonStyle.plain,
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      );
}
