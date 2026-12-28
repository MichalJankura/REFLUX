import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/ids.dart';
import '../../../core/utils/text_search.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/symptom.dart';

/// Creates a custom type, or renames [type].
Future<SymptomType?> showSymptomTypeForm(
  BuildContext context,
  WidgetRef ref, {
  SymptomType? type,
}) =>
    showAppDialog<SymptomType>(context, (_) => _TypeForm(type: type));

class _TypeForm extends ConsumerStatefulWidget {
  const _TypeForm({this.type});

  final SymptomType? type;

  @override
  ConsumerState<_TypeForm> createState() => _TypeFormState();
}

class _TypeFormState extends ConsumerState<_TypeForm> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.type?.name);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final name = _name.text.trim();
    final type = widget.type?.copyWith(name: name) ?? SymptomType(id: newId(), name: name);
    final ok = await runWithFeedback(
      () => ref.read(symptomRepositoryProvider).saveType(type),
      success: tr('Symptóm je uložený.'),
    );
    if (ok && mounted) Navigator.pop(context, type);
  }

  @override
  Widget build(BuildContext context) => AppDialog(
        title: widget.type == null ? tr('Vlastný symptóm') : tr('Premenovať symptóm'),
        actions: [
          AppButton(
            label: tr('Zrušiť'),
            style: AppButtonStyle.secondary,
            onPressed: () => Navigator.pop(context),
          ),
          AppButton(label: tr('Uložiť'), onPressed: _save),
        ],
        child: Form(
          key: _form,
          child: AppTextField(
            controller: _name,
            label: tr('Názov'),
            autofocus: true,
            maxLength: 60,
            onSubmitted: (_) => _save(),
            validator: (v) {
              final wanted = normalizeText(v ?? '');
              if (wanted.isEmpty) return tr('Zadaj názov.');
              final exists = (ref.read(symptomTypesProvider).value ?? const [])
                  .any((t) => t.id != widget.type?.id && normalizeText(t.name) == wanted);
              return exists ? tr('Taký symptóm už v zozname je.') : null;
            },
          ),
        ),
      );
}

/// Choose which symptoms are offered and manage custom ones.
Future<void> showSymptomTypes(BuildContext context) =>
    showAppSheet<void>(context, (_) => const _TypesSheet());

class _TypesSheet extends ConsumerWidget {
  const _TypesSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repository = ref.watch(symptomRepositoryProvider);
    return AppBottomSheet(
      title: tr('Sledované symptómy'),
      footer: AppButton(
        label: tr('Pridať vlastný symptóm'),
        icon: Icons.add_rounded,
        style: AppButtonStyle.tinted,
        expand: true,
        onPressed: () => showSymptomTypeForm(context, ref),
      ),
      child: AsyncView(
        value: ref.watch(symptomTypesProvider),
        builder: (types) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tr('Vypnuté symptómy sa neponúkajú pri zápise. Ich história zostáva.'),
              style: context.text.footnote,
            ),
            const SizedBox(height: Space.s),
            for (final t in types)
              AppListRow(
                padding: const EdgeInsets.symmetric(vertical: 4),
                title: t.name,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (t.isCustom) ...[
                      AppIconButton(
                        icon: Icons.edit_rounded,
                        tooltip: tr('Premenovať {n}', {'n': t.name}),
                        size: 18,
                        onPressed: () => showSymptomTypeForm(context, ref, type: t),
                      ),
                      AppIconButton(
                        icon: Icons.delete_outline_rounded,
                        tooltip: tr('Odstrániť {n}', {'n': t.name}),
                        color: context.colors.danger,
                        size: 18,
                        onPressed: () async {
                          final yes = await confirmDialog(
                            context,
                            title: tr('Odstrániť symptóm?'),
                            message: tr('„{n}“ sa už nebude ponúkať. Doterajšie záznamy zostanú.',
                                {'n': t.name}),
                            confirmLabel: tr('Odstrániť'),
                            destructive: true,
                          );
                          if (yes) {
                            await runWithFeedback(
                              () => repository.deleteType(t.id),
                              success: tr('Symptóm bol odstránený.'),
                            );
                          }
                        },
                      ),
                    ],
                    AppSwitch(
                      value: t.isEnabled,
                      label: t.name,
                      onChanged: (v) =>
                          runWithFeedback(() => repository.saveType(t.copyWith(isEnabled: v))),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
