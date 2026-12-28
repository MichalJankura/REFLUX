import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../core/extensions/date_time_x.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/symptom.dart';
import 'symptom_editor.dart';
import 'symptom_tile.dart';
import 'symptom_types_sheet.dart';

class SymptomsScreen extends ConsumerStatefulWidget {
  const SymptomsScreen({super.key});

  @override
  ConsumerState<SymptomsScreen> createState() => _SymptomsScreenState();
}

class _SymptomsScreenState extends ConsumerState<SymptomsScreen> {
  String? _typeId;
  bool _strongOnly = false;

  /// Days rendered at once; long histories load on request.
  int _visibleDays = 21;

  @override
  Widget build(BuildContext context) => AppPage(
        title: tr('Symptómy'),
        actions: [
          AppIconButton(
            icon: Icons.tune_rounded,
            tooltip: tr('Sledované symptómy'),
            onPressed: () => showSymptomTypes(context),
          ),
          AppIconButton(
            icon: Icons.add_rounded,
            tooltip: tr('Zaznamenať symptóm'),
            filled: true,
            onPressed: () => showSymptomEditor(context),
          ),
        ],
        children: [AsyncView(value: ref.watch(symptomsProvider), builder: _content)],
      );

  Widget _content(List<SymptomEntry> all) {
    if (all.isEmpty) {
      return AppEmptyState(
        icon: Icons.favorite_border_rounded,
        title: tr('Zatiaľ žiadne symptómy'),
        message: tr('Zaznamenaj, ako sa cítiš. Užitočný je aj záznam s intenzitou 0, '
            'keď je všetko v poriadku.'),
        actionLabel: tr('Zaznamenať symptóm'),
        onAction: () => showSymptomEditor(context),
      );
    }
    final names = <String, String>{for (final e in all.reversed) e.typeId: e.typeName};
    final filtered = [
      for (final e in all)
        if ((_typeId == null || e.typeId == _typeId) && (!_strongOnly || e.intensity >= 7)) e,
    ];
    final days = <String, List<SymptomEntry>>{};
    for (final e in filtered) {
      days.putIfAbsent(e.startedAt.dayKey, () => []).add(e);
    }
    final since = DateTime.now().startOfDay.addDays(-6);
    final week = [
      for (final e in all)
        if (!e.startedAt.isBefore(since) && e.intensity > 0) e,
    ];
    return TwoPane(
      sideWidth: 320,
      main: [
        AppChipRow(
          children: [
            AppChip(
              label: tr('Všetky'),
              selected: _typeId == null,
              onTap: () => setState(() => _typeId = null),
            ),
            for (final MapEntry(:key, :value) in names.entries)
              AppChip(
                label: value,
                selected: _typeId == key,
                onTap: () => setState(() => _typeId = _typeId == key ? null : key),
              ),
            AppChip(
              label: tr('Len silné (7+)'),
              selected: _strongOnly,
              onTap: () => setState(() => _strongOnly = !_strongOnly),
            ),
          ],
        ),
        if (filtered.isEmpty)
          AppEmptyState(
            icon: Icons.search_off_rounded,
            title: tr('Nič sa nenašlo'),
            message: tr('Pre zvolený filter nie sú žiadne záznamy.'),
          ),
        for (final MapEntry(:key, :value) in days.entries.take(_visibleDays))
          AppListGroup(
            header: Fmt.fullDate(dayFromKey(key)),
            indent: 74,
            children: [for (final e in value) SymptomTile(e)],
          ),
        if (days.length > _visibleDays)
          AppButton(
            label: tr('Zobraziť staršie'),
            style: AppButtonStyle.secondary,
            onPressed: () => setState(() => _visibleDays += 30),
          ),
      ],
      side: [
        AppSection(
          title: tr('Posledných 7 dní'),
          child: Column(
            children: [
              _StatRow(tr('Záznamy'), '${week.length}'),
              _StatRow(
                tr('Dni s ťažkosťami'),
                '${{for (final e in week) e.startedAt.dayKey}.length} ${tr('zo 7')}',
              ),
              _StatRow(
                tr('Priemerná intenzita'),
                week.isEmpty
                    ? '–'
                    : '${Fmt.number(week.fold(0, (s, e) => s + e.intensity) / week.length)} / 10',
              ),
            ],
          ),
        ),
        AppCard(
          child: Text(
            tr('Ak ťažkosti pretrvávajú, zhoršujú sa alebo ťa znepokojujú, poraď sa s lekárom. '
                'Denník môže byť dobrým podkladom na rozhovor.'),
            style: context.text.subhead,
          ),
        ),
      ],
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Expanded(child: Text(label, style: context.text.callout)),
            Text(value, style: context.text.headline.tabular),
          ],
        ),
      );
}
