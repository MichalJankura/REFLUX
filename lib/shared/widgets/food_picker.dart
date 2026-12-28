import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/app_providers.dart';
import '../../core/l10n/tr.dart';
import '../../core/utils/formatters.dart';
import '../../core/utils/text_search.dart';
import '../../core/widgets/widgets.dart';
import '../../features/food_database/domain/food.dart';
import '../../features/food_database/domain/ingredient_calculator.dart';
import '../models/food_enums.dart';
import '../models/ingredient.dart';
import '../models/nutrition.dart';
import 'nutrition_panel.dart';

/// Result of the picker: a known food, or just a name the user typed.
class FoodChoice {
  const FoodChoice.food(Food this.food) : name = null;
  const FoodChoice.name(String this.name) : food = null;

  final Food? food;
  final String? name;
}

/// Most useful foods first: matches at the start, then favourites.
List<Food> searchFoods(List<Food> foods, String query) {
  final wanted = normalizeText(query);
  int rank(Food f) {
    final name = normalizeText(f.name);
    final base = wanted.isEmpty || name.startsWith(wanted) ? 0 : 2;
    return base + (f.isFavorite ? 0 : 1);
  }

  return foods.where((f) => matchesQuery(query, [f.name, ...f.altNames])).toList()
    ..sort((a, b) {
      final byRank = rank(a).compareTo(rank(b));
      return byRank != 0 ? byRank : normalizeText(a.name).compareTo(normalizeText(b.name));
    });
}

Future<FoodChoice?> showFoodPicker(BuildContext context, {bool allowFreeText = true}) =>
    showAppSheet<FoodChoice>(context, (_) => _FoodPicker(allowFreeText: allowFreeText));

class _FoodPicker extends ConsumerStatefulWidget {
  const _FoodPicker({required this.allowFreeText});

  final bool allowFreeText;

  @override
  ConsumerState<_FoodPicker> createState() => _FoodPickerState();
}

class _FoodPickerState extends ConsumerState<_FoodPicker> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final typed = _query.trim();
    return AppBottomSheet(
      title: tr('Vybrať potravinu'),
      scrollable: false,
      child: AsyncView(
        value: ref.watch(foodsProvider),
        builder: (foods) {
          final results = searchFoods(foods, _query);
          final exact = results.any((f) => normalizeText(f.name) == normalizeText(typed));
          final showFree = widget.allowFreeText && typed.isNotEmpty && !exact;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(Space.xl, Space.xs, Space.xl, Space.m),
                child: AppSearchField(
                  hint: tr('Hľadať potravinu'),
                  autofocus: true,
                  onChanged: (v) => setState(() => _query = v),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: results.length + (showFree ? 1 : 0),
                  itemBuilder: (context, i) {
                    if (showFree && i == 0) {
                      return AppListRow(
                        padding: const EdgeInsets.symmetric(horizontal: Space.xl, vertical: 11),
                        leading: const IconTile(Icons.edit_rounded),
                        title: tr('Pridať „{q}“ bez údajov', {'q': typed}),
                        subtitle: tr('Nutričné hodnoty zostanú neznáme'),
                        onTap: () => Navigator.pop(context, FoodChoice.name(typed)),
                      );
                    }
                    final food = results[i - (showFree ? 1 : 0)];
                    return AppListRow(
                      padding: const EdgeInsets.symmetric(horizontal: Space.xl, vertical: 9),
                      title: food.name,
                      subtitle: [
                        food.category.label,
                        if (food.nutrition[Nutrient.kcal] case final kcal?)
                          '${Fmt.number(kcal, decimals: 0)} kcal ${food.basis.label}',
                      ].join(' · '),
                      trailing: food.isFavorite
                          ? Icon(Icons.star_rounded, size: 18, color: context.colors.warning)
                          : null,
                      onTap: () => Navigator.pop(context, FoodChoice.food(food)),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Picks a food and its amount.
Future<Ingredient?> showIngredientPicker(BuildContext context) async {
  final choice = await showFoodPicker(context);
  if (choice == null || !context.mounted) return null;
  return showAmountSheet(
    context,
    food: choice.food,
    ingredient: choice.food == null
        ? IngredientCalculator.unknown(choice.name!, null, MeasureUnit.gram)
        : null,
  );
}

/// Asks for an amount. Either [food] or [ingredient] must be given; both when
/// an ingredient that comes from the database is edited.
Future<Ingredient?> showAmountSheet(
  BuildContext context, {
  Food? food,
  Ingredient? ingredient,
  bool canBeUncertain = false,
}) =>
    showAppSheet<Ingredient>(
      context,
      maxWidth: 440,
      (_) => _AmountSheet(food: food, ingredient: ingredient, canBeUncertain: canBeUncertain),
    );

class _AmountSheet extends StatefulWidget {
  const _AmountSheet({this.food, this.ingredient, required this.canBeUncertain});

  final Food? food;
  final Ingredient? ingredient;
  final bool canBeUncertain;

  @override
  State<_AmountSheet> createState() => _AmountSheetState();
}

class _AmountSheetState extends State<_AmountSheet> {
  final _form = GlobalKey<FormState>();
  late bool _isUncertain = widget.ingredient?.isUncertain ?? false;
  late final List<MeasureUnit> _units = widget.food != null
      ? IngredientCalculator.unitsFor(widget.food!)
      : widget.ingredient!.baseAmount != null
          // The food is gone, only rescaling in the same unit is possible.
          ? [widget.ingredient!.unit]
          : MeasureUnit.values;
  late MeasureUnit _unit = () {
    final current = widget.ingredient?.unit;
    if (current != null && _units.contains(current)) return current;
    return _units.contains(MeasureUnit.piece) && widget.food != null
        ? MeasureUnit.piece
        : _units.first;
  }();
  late final _amount = TextEditingController(
    text: widget.ingredient?.amount == null
        ? (widget.ingredient != null ? '' : _defaultAmount(_unit))
        : Fmt.number(widget.ingredient!.amount, decimals: 2).replaceAll('\u00A0', ''),
  );

  static String _defaultAmount(MeasureUnit unit) => switch (unit) {
        MeasureUnit.piece => '1',
        MeasureUnit.kilogram || MeasureUnit.liter => '0,1',
        MeasureUnit.gram => '100',
        MeasureUnit.milliliter => '200',
      };

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  Ingredient _result() => _computed().copyWith(isUncertain: _isUncertain);

  Ingredient _computed() {
    final amount = parseDecimal(_amount.text);
    final current = widget.ingredient;
    if (widget.food case final food?) {
      return IngredientCalculator.fromFood(food, amount, _unit, id: current?.id);
    }
    if (current!.baseAmount != null && amount != null && (current.amount ?? 0) > 0) {
      return current.scale(amount / current.amount!);
    }
    return Ingredient(id: current.id, name: current.name, amount: amount, unit: _unit);
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    Navigator.pop(context, _result());
  }

  @override
  Widget build(BuildContext context) {
    final preview = _result();
    return AppBottomSheet(
      title: widget.food?.name ?? widget.ingredient!.name,
      footer: AppButton(label: tr('Potvrdiť'), expand: true, onPressed: _submit),
      child: Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextField.number(
              controller: _amount,
              label: tr('Množstvo'),
              hint: tr('Nepovinné'),
              unit: _unit.label,
              max: 20000,
              onChanged: (_) => setState(() {}),
            ),
            if (_units.length > 1) ...[
              const SizedBox(height: Space.m),
              AppSegmentedControl(
                segments: {for (final u in _units) u: u.label},
                selected: _unit,
                onChanged: (u) => setState(() {
                  if (widget.food != null && _amount.text == _defaultAmount(_unit)) {
                    _amount.text = _defaultAmount(u);
                  }
                  _unit = u;
                }),
              ),
            ],
            const SizedBox(height: Space.l),
            if (widget.food == null && widget.ingredient!.baseAmount == null)
              Text(
                tr('Potravina nie je v databáze, preto sa jej hodnoty nepočítajú.'),
                style: context.text.footnote,
              )
            else
              NutritionHeadline(NutritionSummary.sum([preview.nutrition])),
            if (widget.canBeUncertain) ...[
              const SizedBox(height: Space.l),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      tr('Nie som si istá, že to v jedle bolo'),
                      style: context.text.callout,
                    ),
                  ),
                  AppSwitch(
                    label: tr('Nie som si istá, že to v jedle bolo'),
                    value: _isUncertain,
                    onChanged: (v) => setState(() => _isUncertain = v),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
