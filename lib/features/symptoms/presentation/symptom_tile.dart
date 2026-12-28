import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/symptom.dart';
import 'symptom_editor.dart';

Future<bool> deleteSymptom(WidgetRef ref, SymptomEntry entry) {
  final repository = ref.read(symptomRepositoryProvider);
  return runWithFeedback(
    () => repository.deleteEntry(entry.id),
    success: tr('Záznam bol odstránený.'),
    undoLabel: tr('Vrátiť'),
    onUndo: () => repository.saveEntry(entry),
  );
}

class SymptomTile extends ConsumerWidget {
  const SymptomTile(
    this.entry, {
    this.showDate = false,
    this.padding,
    this.detail,
    super.key,
  });

  final SymptomEntry entry;
  final bool showDate;
  final EdgeInsets? padding;

  /// Extra text, for example how long after a meal it started.
  final String? detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menu = [
      MenuAction(
        tr('Upraviť'),
        Icons.edit_rounded,
        () => showSymptomEditor(context, entry: entry),
      ),
      MenuAction(
        tr('Odstrániť'),
        Icons.delete_outline_rounded,
        () => deleteSymptom(ref, entry),
        destructive: true,
      ),
    ];
    return AppListRow(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: Space.l, vertical: 11),
      leading: IntensityBadge(entry.intensity, size: 44),
      title: entry.typeName,
      subtitle: [
        showDate ? Fmt.dateTime(entry.startedAt) : Fmt.time(entry.startedAt),
        intensityLabel(entry.intensity),
        ?detail,
        if (entry.duration != null) Fmt.duration(entry.duration!),
        if (entry.medication.isNotEmpty) entry.medication,
        if (entry.notes.isNotEmpty) entry.notes,
      ].join(' · '),
      onTap: () => showSymptomEditor(context, entry: entry),
      onSecondaryTapAt: (position) => showAppMenu(context, position, menu),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (entry.isDemo) AppBadge.demo(),
          Builder(
            builder: (button) => AppIconButton(
              icon: Icons.more_horiz_rounded,
              tooltip: tr('Možnosti: {n}', {'n': entry.typeName}),
              color: context.colors.label3,
              onPressed: () => showAppMenu(context, menuPositionBelow(button), menu),
            ),
          ),
        ],
      ),
    );
  }
}
