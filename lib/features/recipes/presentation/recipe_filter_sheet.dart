import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/food_enums.dart';
import '../domain/recipe_filter.dart';

Future<RecipeFilter?> showRecipeFilter(BuildContext context, RecipeFilter filter) =>
    showAppSheet<RecipeFilter>(context, (_) => _FilterSheet(filter));

class _FilterSheet extends ConsumerStatefulWidget {
  const _FilterSheet(this.initial);

  final RecipeFilter initial;

  @override
  ConsumerState<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends ConsumerState<_FilterSheet> {
  late RecipeFilter _f = widget.initial;

  Widget _limit<T extends num>(
    String label,
    List<T> values,
    T? selected,
    String Function(T) text,
    void Function(T?) apply,
  ) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FieldLabel(label),
          Wrap(
            spacing: Space.s,
            runSpacing: Space.s,
            children: [
              for (final v in values)
                AppChip(
                  label: text(v),
                  selected: v == selected,
                  onTap: () => setState(() => apply(v == selected ? null : v)),
                ),
            ],
          ),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final ownAllergens = ref.watch(profileProvider).value?.allergens ?? const <Allergen>{};
    final count = (ref.watch(recipesProvider).value ?? const []).where(_f.matches).length;
    String upTo(num v, String unit) => tr('do {v} {u}', {'v': Fmt.number(v), 'u': unit});
    return AppBottomSheet(
      title: tr('Filtre receptov'),
      footer: Row(
        children: [
          Expanded(
            child: AppButton(
              label: tr('Vymazať'),
              style: AppButtonStyle.secondary,
              onPressed: () => setState(() => _f = RecipeFilter(
                    query: _f.query,
                    scope: _f.scope,
                    category: _f.category,
                  )),
            ),
          ),
          const SizedBox(width: Space.m),
          Expanded(
            child: AppButton(
              label: tr('Zobraziť ({n})', {'n': count}),
              onPressed: () => Navigator.pop(context, _f),
            ),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Space.l,
        children: [
          Text(
            tr('Hodnoty platia na jednu porciu. Recepty s neznámou hodnotou sa skryjú.'),
            style: context.text.footnote,
          ),
          _limit(
            tr('Energia'),
            const [200.0, 350.0, 500.0, 650.0],
            _f.maxKcal,
            (v) => upTo(v, 'kcal'),
            (v) => _f = _f.copyWith(maxKcal: () => v),
          ),
          _limit(
            tr('Tuky'),
            const [5.0, 10.0, 15.0, 25.0],
            _f.maxFat,
            (v) => upTo(v, 'g'),
            (v) => _f = _f.copyWith(maxFat: () => v),
          ),
          _limit(
            tr('Bielkoviny'),
            const [10.0, 20.0, 30.0],
            _f.minProtein,
            (v) => tr('aspoň {v} g', {'v': Fmt.number(v)}),
            (v) => _f = _f.copyWith(minProtein: () => v),
          ),
          _limit(
            tr('Čas prípravy'),
            const [15, 30, 45, 60],
            _f.maxMinutes,
            (v) => upTo(v, 'min'),
            (v) => _f = _f.copyWith(maxMinutes: () => v),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FieldLabel(tr('Bez týchto vlastností')),
              Wrap(
                spacing: Space.s,
                runSpacing: Space.s,
                children: [
                  for (final t in FoodTrait.values)
                    AppChip(
                      label: t.label,
                      selected: _f.without.contains(t),
                      onTap: () => setState(() => _f = _f.copyWith(
                            without: _f.without.contains(t)
                                ? ({..._f.without}..remove(t))
                                : {..._f.without, t},
                          )),
                    ),
                ],
              ),
            ],
          ),
          if (ownAllergens.isNotEmpty)
            Row(
              children: [
                Expanded(
                  child: Text(tr('Skryť recepty s mojimi alergénmi'), style: context.text.callout),
                ),
                AppSwitch(
                  value: _f.withoutAllergens.isNotEmpty,
                  label: tr('Skryť recepty s mojimi alergénmi'),
                  onChanged: (v) => setState(
                    () => _f = _f.copyWith(withoutAllergens: v ? ownAllergens : const {}),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
