import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/ids.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/nutrition.dart';
import '../domain/food.dart';

Future<void> showFoodEditor(BuildContext context, {Food? food, String name = ''}) =>
    showAppSheet<void>(context, (_) => _FoodEditor(food: food, name: name));

class _FoodEditor extends ConsumerStatefulWidget {
  const _FoodEditor({required this.food, required this.name});

  final Food? food;
  final String name;

  @override
  ConsumerState<_FoodEditor> createState() => _FoodEditorState();
}

class _FoodEditorState extends ConsumerState<_FoodEditor> {
  final _form = GlobalKey<FormState>();
  late final Food? _food = widget.food;
  late final _name = TextEditingController(text: _food?.name ?? widget.name);
  late final _altNames = TextEditingController(text: _food?.altNames.join(', '));
  late final _piece = _number(_food?.pieceGrams);
  late final _density = _number(_food?.density);
  late final _ph = _number(_food?.ph);
  late final _source = TextEditingController(text: _food?.source);
  late final _values = {
    for (final n in Nutrient.values) n: _number(_food?.nutrition[n]),
  };
  late FoodCategory _category = _food?.category ?? FoodCategory.other;
  late NutritionBasis _basis = _food?.basis ?? NutritionBasis.per100g;
  late final Set<FoodTrait> _traits = {...?_food?.traits};
  late bool _traitsKnown = _food?.traitsKnown ?? false;
  late final Set<Allergen> _allergens = {...?_food?.allergens};
  bool _saving = false;

  static TextEditingController _number(double? v) =>
      TextEditingController(text: v == null ? '' : Fmt.number(v, decimals: 2));

  @override
  void dispose() {
    for (final c in [_name, _altNames, _piece, _density, _ph, _source, ..._values.values]) {
      c.dispose();
    }
    super.dispose();
  }

  double? _value(Nutrient n) => parseDecimal(_values[n]!.text);

  /// Catches typical typos such as sugars above total carbohydrates.
  String? _consistencyError() {
    double v(Nutrient n) => _value(n) ?? 0;
    if (_value(Nutrient.carbs) != null && v(Nutrient.sugars) > v(Nutrient.carbs)) {
      return tr('Cukry nemôžu byť vyššie ako sacharidy.');
    }
    if (_value(Nutrient.fat) != null && v(Nutrient.saturatedFat) > v(Nutrient.fat)) {
      return tr('Nasýtené tuky nemôžu byť vyššie ako tuky.');
    }
    final sum = v(Nutrient.protein) + v(Nutrient.carbs) + v(Nutrient.fat) + v(Nutrient.fiber);
    if (_basis == NutritionBasis.per100g && sum > 105) {
      return tr('Živiny spolu presahujú 100 g. Skontroluj hodnoty.');
    }
    return null;
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    if (_consistencyError() case final error?) {
      showAppMessage(error);
      return;
    }
    setState(() => _saving = true);
    final now = DateTime.now();
    final food = Food(
      id: _food?.id ?? newId(),
      name: _name.text.trim(),
      altNames: [
        for (final part in _altNames.text.split(','))
          if (part.trim().isNotEmpty) part.trim(),
      ],
      category: _category,
      basis: _basis,
      nutrition: Nutrition({for (final n in Nutrient.values) n: ?_value(n)}),
      traits: _traits,
      traitsKnown: _traitsKnown || _traits.isNotEmpty,
      ph: parseDecimal(_ph.text),
      allergens: _allergens,
      pieceGrams: parseDecimal(_piece.text),
      density: parseDecimal(_density.text),
      source: _source.text.trim(),
      isFavorite: _food?.isFavorite ?? false,
      createdAt: _food?.createdAt ?? now,
      updatedAt: now,
    );
    final ok = await runWithFeedback(
      () => ref.read(foodRepositoryProvider).saveFood(food),
      success: tr('Potravina je uložená.'),
    );
    if (!mounted) return;
    setState(() => _saving = false);
    if (ok) Navigator.pop(context);
  }

  Widget _toggles<T>(List<T> all, Set<T> selected, String Function(T) label) => Wrap(
        spacing: Space.s,
        runSpacing: Space.s,
        children: [
          for (final v in all)
            AppChip(
              label: label(v),
              selected: selected.contains(v),
              onTap: () => setState(() => selected.remove(v) || selected.add(v)),
            ),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final unit = _basis == NutritionBasis.per100g ? 'g' : 'ml';
    return AppBottomSheet(
      title: _food == null ? tr('Nová potravina') : tr('Upraviť potravinu'),
      footer: AppButton(
        label: tr('Uložiť'),
        expand: true,
        isLoading: _saving,
        onPressed: _save,
      ),
      child: Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Space.l,
          children: [
            AppTextField(
              controller: _name,
              label: tr('Názov'),
              maxLength: 100,
              validator: (v) => (v ?? '').trim().isEmpty ? tr('Zadaj názov.') : null,
            ),
            AppTextField(
              controller: _altNames,
              label: tr('Iné názvy'),
              hint: tr('Oddelené čiarkou'),
              maxLength: 200,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FieldLabel(tr('Kategória')),
                Wrap(
                  spacing: Space.s,
                  runSpacing: Space.s,
                  children: [
                    for (final c in FoodCategory.values)
                      AppChip(
                        label: c.label,
                        selected: c == _category,
                        onTap: () => setState(() => _category = c),
                      ),
                  ],
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FieldLabel(tr('Hodnoty sú uvedené')),
                AppSegmentedControl(
                  segments: {for (final b in NutritionBasis.values) b: b.label},
                  selected: _basis,
                  onChanged: (b) => setState(() => _basis = b),
                ),
              ],
            ),
            Text(
              tr('Nevyplnená hodnota sa berie ako neznáma, nie ako nula.'),
              style: context.text.footnote,
            ),
            ResponsiveGrid(
              minItemWidth: 190,
              maxColumns: 2,
              spacing: Space.m,
              children: [
                for (final n in Nutrient.values)
                  AppTextField.number(
                    controller: _values[n],
                    label: n.label,
                    unit: n.unit,
                    max: n == Nutrient.kcal ? 950 : (n == Nutrient.caffeine ? 5000 : 100),
                  ),
              ],
            ),
            ResponsiveGrid(
              minItemWidth: 190,
              maxColumns: 2,
              spacing: Space.m,
              children: [
                AppTextField.number(
                  controller: _piece,
                  label: tr('Hmotnosť 1 kusa'),
                  unit: unit,
                  min: 0.1,
                  max: 5000,
                ),
                AppTextField.number(
                  controller: _density,
                  label: tr('Hustota'),
                  unit: 'g/ml',
                  min: 0.1,
                  max: 3,
                ),
                AppTextField.number(controller: _ph, label: tr('Približné pH'), max: 14),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FieldLabel(tr('Vlastnosti pri refluxe')),
                _toggles(FoodTrait.values, _traits, (t) => t.label),
                const SizedBox(height: Space.s),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        tr('Zoznam vlastností je úplný'),
                        style: context.text.callout,
                      ),
                    ),
                    AppSwitch(
                      value: _traitsKnown || _traits.isNotEmpty,
                      label: tr('Zoznam vlastností je úplný'),
                      onChanged: _traits.isNotEmpty
                          ? null
                          : (v) => setState(() => _traitsKnown = v),
                    ),
                  ],
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FieldLabel(tr('Alergény')),
                _toggles(Allergen.values, _allergens, (a) => a.label),
              ],
            ),
            AppTextField(
              controller: _source,
              label: tr('Zdroj údajov'),
              hint: tr('Napríklad obal výrobku'),
              maxLength: 120,
            ),
          ],
        ),
      ),
    );
  }
}
