import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/app_providers.dart';
import '../../core/l10n/tr.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/widgets.dart';
import '../models/ingredient.dart';
import '../models/nutrition.dart';
import 'food_picker.dart';

String amountText(Ingredient i) =>
    i.amount == null ? tr('množstvo nezadané') : '${Fmt.number(i.amount)} ${i.unit.label}';

/// Editable list of ingredients shared by meals, recipes and plans.
class IngredientListEditor extends ConsumerWidget {
  const IngredientListEditor({
    required this.ingredients,
    required this.onChanged,
    this.canBeUncertain = false,
    super.key,
  });

  final List<Ingredient> ingredients;
  final ValueChanged<List<Ingredient>> onChanged;

  /// Lets the user say they are not sure an item was in the dish.
  final bool canBeUncertain;

  void _replace(Ingredient old, Ingredient value) =>
      onChanged([for (final i in ingredients) i.id == old.id ? value : i]);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final foods = ref.watch(foodByIdProvider);

    Future<void> editAmount(Ingredient i) async {
      final result = await showAmountSheet(
        context,
        food: foods[i.foodId],
        ingredient: i,
        canBeUncertain: canBeUncertain,
      );
      if (result != null) _replace(i, result);
    }

    Future<void> swap(Ingredient i) async {
      final result = await showIngredientPicker(context);
      if (result != null) _replace(i, result);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final i in ingredients)
          AppListRow(
            key: ValueKey(i.id),
            padding: const EdgeInsets.symmetric(horizontal: Space.xs, vertical: 6),
            title: i.name,
            subtitle: [
              if (i.isUncertain) tr('neisté'),
              amountText(i),
              if (i.nutrition[Nutrient.kcal] case final kcal?)
                '${Fmt.number(kcal, decimals: 0)} kcal'
              else
                tr('hodnoty neznáme'),
            ].join(' · '),
            onTap: () => editAmount(i),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (i.isUncertain)
                  AppIconButton(
                    icon: Icons.check_rounded,
                    tooltip: tr('Potvrdiť {n}', {'n': i.name}),
                    onPressed: () => _replace(i, i.copyWith(isUncertain: false)),
                  ),
                AppIconButton(
                  icon: Icons.swap_horiz_rounded,
                  tooltip: tr('Nahradiť inou potravinou'),
                  color: context.colors.label2,
                  onPressed: () => swap(i),
                ),
                AppIconButton(
                  icon: Icons.close_rounded,
                  tooltip: tr('Odstrániť {n}', {'n': i.name}),
                  color: context.colors.label2,
                  size: 18,
                  onPressed: () => onChanged([
                    for (final other in ingredients)
                      if (other.id != i.id) other,
                  ]),
                ),
              ],
            ),
          ),
        if (ingredients.isNotEmpty) const SizedBox(height: Space.s),
        AppButton(
          label: tr('Pridať potravinu'),
          icon: Icons.add_rounded,
          style: AppButtonStyle.tinted,
          onPressed: () async {
            final added = await showIngredientPicker(context);
            if (added != null) onChanged([...ingredients, added]);
          },
        ),
      ],
    );
  }
}
