import '../../../core/utils/ids.dart';
import '../../../core/utils/text_search.dart';
import '../../../shared/models/food_enums.dart';
import 'planned_meal.dart';

class ShoppingItem {
  const ShoppingItem({
    required this.key,
    required this.name,
    this.amount,
    this.unit = MeasureUnit.gram,
    this.isChecked = false,
    this.isCustom = false,
    this.usedIn = const [],
  });

  /// Stable key within a week, so a tick survives changes to the plan.
  final String key;
  final String name;

  /// Null when at least one planned use has no amount.
  final double? amount;
  final MeasureUnit unit;
  final bool isChecked;
  final bool isCustom;
  final List<String> usedIn;

  static ShoppingItem custom(String name) =>
      ShoppingItem(key: 'custom:${newId()}', name: name, isCustom: true);
}

/// Merges the ingredients of planned meals into one list.
abstract final class ShoppingListBuilder {
  static List<ShoppingItem> build(Iterable<PlannedMeal> meals, {Set<String> checked = const {}}) {
    final groups = <String, _Group>{};
    for (final meal in meals) {
      if (meal.isConsumed) continue;
      for (final ingredient in meal.ingredients) {
        final (factor, unit) = switch (ingredient.unit) {
          MeasureUnit.kilogram => (1000.0, MeasureUnit.gram),
          MeasureUnit.liter => (1000.0, MeasureUnit.milliliter),
          final u => (1.0, u),
        };
        // Different dimensions (g vs ks) stay on separate lines: merging them
        // would need a conversion the food may not define.
        final key = '${ingredient.foodId ?? normalizeText(ingredient.name)}|${unit.name}';
        final group = groups.putIfAbsent(key, () => _Group(ingredient.name, unit));
        if (ingredient.amount == null) {
          group.hasUnknown = true;
        } else {
          group.amount += ingredient.amount! * factor;
        }
        group.usedIn.add(meal.name);
      }
    }
    final items = [
      for (final MapEntry(:key, value: g) in groups.entries)
        ShoppingItem(
          key: key,
          name: g.name,
          amount: g.hasUnknown ? null : g.amount,
          unit: g.unit,
          isChecked: checked.contains(key),
          usedIn: g.usedIn.toList(),
        ),
    ]..sort((a, b) => normalizeText(a.name).compareTo(normalizeText(b.name)));
    return items;
  }
}

class _Group {
  _Group(this.name, this.unit);

  final String name;
  final MeasureUnit unit;
  double amount = 0;
  bool hasUnknown = false;
  final Set<String> usedIn = {};
}
