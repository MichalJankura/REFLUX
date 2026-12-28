import 'package:material_ui/material_ui.dart';

import '../../core/l10n/tr.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/widgets.dart';
import '../models/nutrition.dart';

String nutrientText(NutritionSummary n, Nutrient nutrient) {
  final value = n[nutrient];
  if (value == null) return tr('neznáme');
  final text = '${Fmt.number(value, decimals: nutrient.decimals)} ${nutrient.unit}';
  return n.isPartial(nutrient) ? tr('min. {v}', {'v': text}) : text;
}

/// Energy and macronutrients at a glance.
class NutritionHeadline extends StatelessWidget {
  const NutritionHeadline(this.nutrition, {super.key});

  final NutritionSummary nutrition;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          for (final (i, n) in const [
            Nutrient.kcal,
            Nutrient.protein,
            Nutrient.carbs,
            Nutrient.fat,
          ].indexed) ...[
            if (i > 0) const SizedBox(width: Space.s),
            Expanded(
              child: Semantics(
                label: '${n.label}: ${nutrientText(nutrition, n)}',
                excludeSemantics: true,
                child: Column(
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: nutrition[n] == null
                                  ? '–'
                                  : Fmt.number(nutrition[n], decimals: n == Nutrient.kcal ? 0 : 1),
                              style: context.text.title3.tabular,
                            ),
                            TextSpan(text: ' ${n.unit}', style: context.text.caption),
                          ],
                        ),
                      ),
                    ),
                    Text(
                      n.label,
                      style: context.text.caption,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      );
}

/// Full table. Missing values stay visible as unknown.
class NutritionTable extends StatelessWidget {
  const NutritionTable(this.nutrition, {super.key});

  final NutritionSummary nutrition;

  @override
  Widget build(BuildContext context) {
    final partial = Nutrient.values.any(nutrition.isPartial);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final n in Nutrient.values)
          if (n != Nutrient.caffeine || nutrition[n] != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  Expanded(child: Text(n.label, style: context.text.callout)),
                  Text(
                    nutrientText(nutrition, n),
                    style: context.text.callout.tabular.copyWith(
                      color:
                          nutrition[n] == null ? context.colors.label3 : context.colors.label,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
        const SizedBox(height: Space.s),
        Text(
          partial
              ? tr('Hodnoty sú orientačné. „min.“ znamená, že pri niektorej ingrediencii údaj chýba.')
              : tr('Hodnoty sú orientačné, vypočítané z databázy potravín.'),
          style: context.text.footnote,
        ),
      ],
    );
  }
}
