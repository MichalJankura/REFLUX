import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/nutrition.dart';
import '../../../shared/widgets/food_picker.dart';
import '../../../shared/widgets/nutrition_panel.dart';
import '../../food_diary/domain/meal_factory.dart';
import '../domain/food.dart';
import 'food_editor.dart';

Future<void> showFoodDetail(BuildContext context, String id) => showAppSheet<void>(
      context,
      (_) => _FoodDetail(id: id, page: context),
    );

class _FoodDetail extends ConsumerWidget {
  const _FoodDetail({required this.id, required this.page});

  final String id;

  /// Outlives the sheet; used to navigate after closing it.
  final BuildContext page;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final food = ref.watch(foodByIdProvider)[id];
    if (food == null) return const SizedBox.shrink();
    final profile = ref.watch(profileProvider).value;
    final isTrigger = (profile?.triggerFoodIds.contains(food.id) ?? false) ||
        (profile?.triggerTraits.intersection(food.traits).isNotEmpty ?? false);
    final repository = ref.read(foodRepositoryProvider);
    return AppBottomSheet(
      title: food.name,
      footer: Row(
        children: [
          Expanded(
            child: AppButton(
              label: tr('Pridať do denníka'),
              icon: Icons.add_rounded,
              onPressed: () async {
                final ingredient = await showAmountSheet(context, food: food);
                if (ingredient == null || !context.mounted) return;
                Navigator.pop(context);
                if (!page.mounted) return;
                page.push(
                  Routes.mealEdit,
                  extra: MealFactory.blank().copyWith(name: food.name, ingredients: [ingredient]),
                );
              },
            ),
          ),
          if (food.isCustom) ...[
            AppIconButton(
              icon: Icons.edit_rounded,
              tooltip: tr('Upraviť'),
              onPressed: () => showFoodEditor(context, food: food),
            ),
            AppIconButton(
              icon: Icons.delete_outline_rounded,
              tooltip: tr('Odstrániť'),
              color: context.colors.danger,
              onPressed: () async {
                Navigator.pop(context);
                await runWithFeedback(
                  () => repository.deleteFood(food.id),
                  success: tr('Potravina bola odstránená. Staré záznamy zostali.'),
                  undoLabel: tr('Vrátiť'),
                  onUndo: () => repository.saveFood(food),
                );
              },
            ),
          ],
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: Space.s,
            runSpacing: Space.s,
            children: [
              AppBadge(food.category.label, tone: BadgeTone.info),
              AppBadge(
                food.confidence.label,
                tone: food.confidence == DataConfidence.demo
                    ? BadgeTone.warning
                    : BadgeTone.neutral,
              ),
              if (isTrigger)
                AppBadge(
                  tr('Tvoj známy spúšťač'),
                  tone: BadgeTone.danger,
                  icon: Icons.person_pin_circle_rounded,
                ),
            ],
          ),
          if (food.altNames.isNotEmpty) ...[
            const SizedBox(height: Space.s),
            Text(
              tr('Aj ako: {n}', {'n': food.altNames.join(', ')}),
              style: context.text.footnote,
            ),
          ],
          const SizedBox(height: Space.xl),
          Text(
            tr('Nutričné hodnoty {b}', {'b': food.basis.label}),
            style: context.text.headline,
          ),
          const SizedBox(height: Space.s),
          NutritionTable(NutritionSummary.sum([food.nutrition])),
          const SizedBox(height: Space.xl),
          Text(tr('Vlastnosti pri refluxe'), style: context.text.headline),
          const SizedBox(height: Space.s),
          if (!food.traitsKnown)
            Text(tr('Vlastnosti nie sú známe.'), style: context.text.subhead)
          else if (food.traits.isEmpty)
            Text(
              tr('Žiadna zo sledovaných vlastností.'),
              style: context.text.subhead,
            )
          else
            Wrap(
              spacing: Space.s,
              runSpacing: Space.s,
              children: [
                for (final t in food.traits) AppBadge(t.label, tone: BadgeTone.warning),
              ],
            ),
          if (food.ph != null) ...[
            const SizedBox(height: Space.s),
            Text(
              tr('Približné pH: {v}', {'v': Fmt.number(food.ph)}),
              style: context.text.callout,
            ),
          ],
          const SizedBox(height: Space.xl),
          Text(tr('Alergény'), style: context.text.headline),
          const SizedBox(height: Space.xs),
          Text(
            food.allergens.isEmpty
                ? tr('Nie sú uvedené. Pri kúpenej potravine skontroluj obal.')
                : food.allergens.map((a) => a.label).join(', '),
            style: context.text.subhead,
          ),
          const SizedBox(height: Space.xl),
          Text(
            [
              if (food.source.isNotEmpty) tr('Zdroj: {s}', {'s': food.source}),
              tr('Aktualizované {d}', {'d': Fmt.date(food.updatedAt)}),
            ].join(' · '),
            style: context.text.footnote,
          ),
        ],
      ),
    );
  }
}
