import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/ids.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/symptom.dart';
import 'symptom_types_sheet.dart';

/// Opens the form for a new record, or for [entry] when given.
Future<void> showSymptomEditor(
  BuildContext context, {
  SymptomEntry? entry,
  DateTime? lastMealAt,
}) =>
    showAppSheet<void>(
      context,
      (_) => _SymptomEditor(entry: entry, lastMealAt: lastMealAt),
    );

class _SymptomEditor extends ConsumerStatefulWidget {
  const _SymptomEditor({this.entry, this.lastMealAt});

  final SymptomEntry? entry;
  final DateTime? lastMealAt;

  @override
  ConsumerState<_SymptomEditor> createState() => _SymptomEditorState();
}

class _SymptomEditorState extends ConsumerState<_SymptomEditor> {
  final _form = GlobalKey<FormState>();
  late final SymptomEntry? _entry = widget.entry;

  /// Type id to intensity, in the order of selection.
  late final Map<String, int> _selected = {
    if (_entry != null) _entry.typeId: _entry.intensity,
  };
  late DateTime _startedAt = _entry?.startedAt ?? DateTime.now();
  late Duration? _duration = _entry?.duration;
  late final _notes = TextEditingController(text: _entry?.notes);
  late final _medication = TextEditingController(text: _entry?.medication);
  late final _sleepHours = TextEditingController(
    text: _entry?.context.sleepHours == null ? '' : Fmt.number(_entry!.context.sleepHours),
  );
  late MedicationRelief? _relief = _entry?.reliefAfterMedication;
  late int? _stress = _entry?.context.stress;
  late int? _sleepQuality = _entry?.context.sleepQuality;
  late ActivityLevel? _activity = _entry?.context.activity;
  late BodyPosition? _position = _entry?.context.position;
  late DateTime? _bedtime = _entry?.context.bedtimeAt;

  /// Taken from the diary unless the user sets it by hand.
  late DateTime? _lastMeal =
      _entry != null ? _entry.context.lastMealAt : widget.lastMealAt ?? _findLastMeal();
  late bool _lastMealPicked = _entry != null || widget.lastMealAt != null;
  late bool _showContext = _entry != null && !_entry.context.isEmpty;
  bool _saving = false;
  bool _missingSelection = false;

  static const _durations = [15, 30, 60, 120, 240, 480];

  DateTime? _findLastMeal() {
    for (final m in ref.read(mealsProvider).value ?? const []) {
      if (!m.consumedAt.isAfter(_startedAt)) {
        final at = m.consumedAt as DateTime;
        return _startedAt.difference(at) <= const Duration(hours: 24) ? at : null;
      }
    }
    return null;
  }

  @override
  void dispose() {
    _notes.dispose();
    _medication.dispose();
    _sleepHours.dispose();
    super.dispose();
  }

  Future<void> _save(List<SymptomType> types) async {
    if (_selected.isEmpty) {
      setState(() => _missingSelection = true);
      return;
    }
    if (!_form.currentState!.validate()) return;
    if (_startedAt.isAfter(DateTime.now())) {
      showAppMessage(tr('Čas nemôže byť v budúcnosti.'));
      return;
    }
    setState(() => _saving = true);
    final now = DateTime.now();
    final names = {for (final t in types) t.id: t.name};
    final medication = _medication.text.trim();
    final circumstances = SymptomContext(
      stress: _stress,
      sleepQuality: _sleepQuality,
      activity: _activity,
      position: _position,
      lastMealAt: _lastMeal,
      bedtimeAt: _bedtime,
      sleepHours: parseDecimal(_sleepHours.text),
    );
    final entries = [
      for (final MapEntry(key: typeId, value: intensity) in _selected.entries)
        SymptomEntry(
          id: _entry?.id ?? newId(),
          typeId: typeId,
          typeName: names[typeId] ?? _entry?.typeName ?? '',
          intensity: intensity,
          startedAt: _startedAt,
          duration: _duration,
          notes: _notes.text.trim(),
          medication: medication,
          reliefAfterMedication: medication.isEmpty ? null : _relief,
          context: circumstances,
          isDemo: _entry?.isDemo ?? false,
          createdAt: _entry?.createdAt ?? now,
          updatedAt: now,
        ),
    ];
    final ok = await runWithFeedback(
      () => ref.read(symptomRepositoryProvider).saveEntries(entries),
      success: _entry != null
          ? tr('Zmeny sú uložené.')
          : entries.length == 1
              ? tr('Symptóm je zaznamenaný.')
              : tr('Zaznamenané symptómy: {n}.', {'n': entries.length}),
    );
    if (!mounted) return;
    setState(() => _saving = false);
    if (ok) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final types = ref.watch(symptomTypesProvider);
    final all = types.value ?? const <SymptomType>[];
    return AppBottomSheet(
      title: _entry == null ? tr('Ako sa cítiš?') : tr('Upraviť symptóm'),
      footer: AppButton(
        label: tr('Uložiť'),
        icon: Icons.check_rounded,
        expand: true,
        isLoading: _saving,
        onPressed: () => _save(all),
      ),
      child: AsyncView(
        value: types,
        builder: (types) => Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_entry == null) ..._selection(types),
              for (final id in _selected.keys) ...[
                _IntensitySlider(
                  label: types.where((t) => t.id == id).firstOrNull?.name ??
                      _entry?.typeName ??
                      '',
                  value: _selected[id]!,
                  onChanged: (v) => setState(() => _selected[id] = v),
                ),
                const SizedBox(height: Space.m),
              ],
              const SizedBox(height: Space.xs),
              AppDatePicker(
                label: tr('Začiatok'),
                value: _startedAt,
                onChanged: (d) => setState(() {
                  _startedAt = d;
                  if (!_lastMealPicked) _lastMeal = _findLastMeal();
                }),
              ),
              const SizedBox(height: Space.l),
              FieldLabel(tr('Trvanie')),
              Wrap(
                spacing: Space.s,
                runSpacing: Space.s,
                children: [
                  for (final minutes in {
                    ..._durations,
                    if (_duration != null) _duration!.inMinutes,
                  })
                    AppChip(
                      label: Fmt.duration(Duration(minutes: minutes)),
                      selected: _duration?.inMinutes == minutes,
                      onTap: () => setState(() {
                        _duration = _duration?.inMinutes == minutes
                            ? null
                            : Duration(minutes: minutes);
                      }),
                    ),
                ],
              ),
              const SizedBox(height: Space.l),
              AppTextField(
                controller: _notes,
                label: tr('Poznámka'),
                maxLines: 3,
                maxLength: 1000,
              ),
              const SizedBox(height: Space.l),
              AppTextField(
                controller: _medication,
                label: tr('Užitý liek alebo prípravok'),
                hint: tr('Nepovinné'),
                maxLength: 120,
                onChanged: (_) => setState(() {}),
              ),
              if (_medication.text.trim().isNotEmpty) ...[
                const SizedBox(height: Space.m),
                FieldLabel(tr('Úľava po užití')),
                _choice(MedicationRelief.values, _relief, (r) => r.label, (r) => _relief = r),
              ],
              const SizedBox(height: Space.l),
              AppButton(
                label: _showContext ? tr('Skryť okolnosti') : tr('Pridať okolnosti (nepovinné)'),
                icon: _showContext ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                style: AppButtonStyle.secondary,
                small: true,
                onPressed: () => setState(() => _showContext = !_showContext),
              ),
              if (_showContext) ..._contextFields(),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _selection(List<SymptomType> types) => [
        Text(
          tr('Vyber jeden alebo viac symptómov.'),
          style: context.text.subhead.copyWith(
            color: _missingSelection && _selected.isEmpty ? context.colors.danger : null,
          ),
        ),
        const SizedBox(height: Space.m),
        Wrap(
          spacing: Space.s,
          runSpacing: Space.s,
          children: [
            for (final t in types)
              if (t.isEnabled || _selected.containsKey(t.id))
                AppChip(
                  label: t.name,
                  selected: _selected.containsKey(t.id),
                  onTap: () => setState(() {
                    if (_selected.remove(t.id) == null) _selected[t.id] = 3;
                  }),
                ),
            AppChip(
              label: tr('Vlastný symptóm'),
              icon: Icons.add_rounded,
              onTap: () async {
                final created = await showSymptomTypeForm(context, ref);
                if (created != null) setState(() => _selected[created.id] = 3);
              },
            ),
          ],
        ),
        const SizedBox(height: Space.xl),
      ];

  Widget _choice<T>(
    List<T> values,
    T? selected,
    String Function(T) label,
    ValueChanged<T?> assign,
  ) =>
      Wrap(
        spacing: Space.s,
        runSpacing: Space.s,
        children: [
          for (final v in values)
            AppChip(
              label: label(v),
              selected: v == selected,
              onTap: () => setState(() => assign(v == selected ? null : v)),
            ),
        ],
      );

  List<Widget> _contextFields() => [
        const SizedBox(height: Space.l),
        FieldLabel(tr('Stres (1 = pokoj, 5 = veľký)')),
        _choice(const [1, 2, 3, 4, 5], _stress, (v) => '$v', (v) => _stress = v),
        const SizedBox(height: Space.l),
        FieldLabel(tr('Kvalita spánku (1 = zlá, 5 = výborná)')),
        _choice(const [1, 2, 3, 4, 5], _sleepQuality, (v) => '$v', (v) => _sleepQuality = v),
        const SizedBox(height: Space.l),
        FieldLabel(tr('Fyzická aktivita')),
        _choice(ActivityLevel.values, _activity, (v) => v.label, (v) => _activity = v),
        const SizedBox(height: Space.l),
        FieldLabel(tr('Poloha tela')),
        _choice(BodyPosition.values, _position, (v) => v.label, (v) => _position = v),
        const SizedBox(height: Space.l),
        AppDatePicker(
          label: tr('Posledné jedlo'),
          value: _lastMeal,
          onChanged: (d) => setState(() {
            _lastMeal = d;
            _lastMealPicked = true;
          }),
          onClear: () => setState(() {
            _lastMeal = null;
            _lastMealPicked = true;
          }),
        ),
        const SizedBox(height: Space.l),
        AppDatePicker(
          label: tr('Kedy si išla spať'),
          value: _bedtime,
          onChanged: (d) => setState(() => _bedtime = d),
          onClear: () => setState(() => _bedtime = null),
        ),
        const SizedBox(height: Space.l),
        AppTextField.number(
          controller: _sleepHours,
          label: tr('Dĺžka spánku'),
          unit: 'h',
          max: 24,
        ),
      ];
}

class _IntensitySlider extends StatelessWidget {
  const _IntensitySlider({required this.label, required this.value, required this.onChanged});

  final String label;
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final color = context.colors.intensity(value);
    return Container(
      padding: const EdgeInsets.fromLTRB(Space.l, Space.m, Space.l, Space.m),
      decoration: BoxDecoration(
        color: context.colors.fill,
        borderRadius: BorderRadius.circular(Radii.m),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Text(label, style: context.text.headline)),
              Text(intensityLabel(value), style: context.text.subhead),
              const SizedBox(width: Space.m),
              IntensityBadge(value, size: 34),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(activeTrackColor: color),
            child: Slider(
              value: value.toDouble(),
              max: 10,
              divisions: 10,
              label: '$value',
              semanticFormatterCallback: (v) =>
                  tr('{l}: {n} z 10', {'l': label, 'n': v.round()}),
              onChanged: (v) => onChanged(v.round()),
            ),
          ),
        ],
      ),
    );
  }
}
