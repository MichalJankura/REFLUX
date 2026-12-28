import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/ingredient.dart';
import '../../../shared/widgets/ingredient_list_editor.dart';
import '../../../shared/widgets/nutrition_panel.dart';
import '../../../shared/widgets/photo.dart';
import '../../food_intelligence/presentation/assessment_panel.dart';
import '../../symptoms/domain/symptom.dart';
import '../../symptoms/presentation/symptom_editor.dart';
import '../../symptoms/presentation/symptom_tile.dart';
import '../domain/meal.dart';
import '../domain/meal_recognition.dart';
import 'meal_actions.dart';

class MealDetailScreen extends ConsumerWidget {
  const MealDetailScreen({required this.id, super.key});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meals = ref.watch(mealsProvider);
    final meal = meals.value?.where((m) => m.id == id).firstOrNull;
    if (meal == null) {
      return AppPage(
        title: tr('Jedlo'),
        isDetail: true,
        fallbackRoute: Routes.diary,
        children: [
          if (meals.isLoading)
            const AppLoadingState()
          else
            AppEmptyState(
              icon: Icons.restaurant_rounded,
              title: tr('Jedlo sa nenašlo'),
              message: tr('Záznam bol pravdepodobne odstránený.'),
              actionLabel: tr('Späť do denníka'),
              onAction: () => context.go(Routes.diary),
            ),
        ],
      );
    }
    final hours = ref.watch(settingsProvider).value?.symptomWindowHours ?? 4;
    final after = [
      for (final s in ref.watch(symptomsProvider).value ?? const <SymptomEntry>[])
        if (!s.startedAt.isBefore(meal.consumedAt) &&
            s.startedAt.difference(meal.consumedAt) <= Duration(hours: hours))
          s,
    ].reversed.toList();

    return AppPage(
      title: meal.name,
      isDetail: true,
      fallbackRoute: Routes.diary,
      actions: [
        AppIconButton(
          icon: Icons.replay_rounded,
          tooltip: tr('Zopakovať jedlo'),
          onPressed: () => MealActions.repeat(context, meal),
        ),
        AppIconButton(
          icon: Icons.edit_rounded,
          tooltip: tr('Upraviť'),
          onPressed: () => MealActions.edit(context, meal),
        ),
        AppIconButton(
          icon: Icons.delete_outline_rounded,
          tooltip: tr('Odstrániť'),
          color: context.colors.danger,
          onPressed: () async {
            if (await MealActions.delete(ref, meal) && context.mounted) {
              AppPage.goBack(context, Routes.diary);
            }
          },
        ),
      ],
      children: [
        TwoPane(
          main: [
            _Header(meal),
            AppSection(
              title: tr('Ingrediencie'),
              child: meal.ingredients.isEmpty
                  ? AppEmptyState(
                      compact: true,
                      icon: Icons.eco_outlined,
                      title: tr('Bez ingrediencií'),
                      message: tr('Doplnením zloženia získaš nutričné hodnoty a presnejšiu analytiku.'),
                      actionLabel: tr('Doplniť zloženie'),
                      onAction: () => MealActions.edit(context, meal),
                    )
                  : IngredientTable(meal.ingredients),
            ),
            AppSection(
              title: tr('Symptómy do {h} hodín po jedle', {'h': hours}),
              subtitle: tr('Časová blízkosť neznamená, že ich jedlo spôsobilo.'),
              trailing: AppIconButton(
                icon: Icons.add_rounded,
                tooltip: tr('Pridať symptóm'),
                onPressed: () => showSymptomEditor(context, lastMealAt: meal.consumedAt),
              ),
              child: after.isEmpty
                  ? Text(tr('V tomto čase nie je žiadny záznam.'), style: context.text.subhead)
                  : Column(
                      children: [
                        for (final s in after)
                          SymptomTile(s, padding: const EdgeInsets.symmetric(vertical: 8)),
                      ],
                    ),
            ),
          ],
          side: [
            AppSection(
              title: tr('Nutričné hodnoty'),
              child: NutritionTable(meal.nutritionalValues),
            ),
            AssessmentPanel(
              ingredients: meal.ingredients,
              preparation: meal.preparationMethod,
            ),
            if (meal.recognition case final r?) _RecognitionSection(r),
          ],
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header(this.meal);

  final Meal meal;

  @override
  Widget build(BuildContext context) => AppCard(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (meal.photoPath != null)
              AppPhoto(name: meal.photoPath, height: 220, width: double.infinity, radius: 0),
            Padding(
              padding: const EdgeInsets.all(Space.l + 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: Space.s,
                    runSpacing: Space.s,
                    children: [
                      AppBadge(meal.category.label, tone: BadgeTone.info),
                      AppBadge(Fmt.dateTime(meal.consumedAt), icon: Icons.schedule_rounded),
                      AppBadge(tr('{p} porcia', {'p': meal.portionSize.label})),
                      if (meal.preparationMethod != null)
                        AppBadge(meal.preparationMethod!.label),
                      if (meal.source == MealSource.scanner)
                        AppBadge(tr('Zo skenera'), icon: Icons.center_focus_strong_rounded),
                      if (meal.isDemo) AppBadge.demo(),
                    ],
                  ),
                  const SizedBox(height: Space.l),
                  NutritionHeadline(meal.nutritionalValues),
                  if (meal.notes.isNotEmpty) ...[
                    const SizedBox(height: Space.l),
                    Text(meal.notes, style: context.text.callout),
                  ],
                ],
              ),
            ),
          ],
        ),
      );
}

/// Keeps visible which part of the entry came from the model.
class _RecognitionSection extends StatelessWidget {
  const _RecognitionSection(this.recognition);

  final MealRecognition recognition;

  @override
  Widget build(BuildContext context) {
    final r = recognition;
    return AppSection(
      title: tr('Rozpoznanie z fotografie'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final c in r.candidates.take(3))
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      c.foodId == r.confirmedFoodId
                          ? tr('{n} (potvrdené)', {'n': c.name})
                          : c.name,
                      style: context.text.callout,
                    ),
                  ),
                  Text(Fmt.percent(c.confidence), style: context.text.subhead.tabular),
                ],
              ),
            ),
          const SizedBox(height: Space.s),
          Text(
            [
              if (r.confirmed == null) tr('Názov jedla je zadaný ručne.'),
              tr('Percentá sú odhad modelu. Rozpoznávanie prebehlo v tomto zariadení.'),
            ].join(' '),
            style: context.text.footnote,
          ),
        ],
      ),
    );
  }
}

/// Read-only ingredient list used by meal and recipe details.
class IngredientTable extends StatelessWidget {
  const IngredientTable(this.ingredients, {super.key});

  final List<Ingredient> ingredients;

  @override
  Widget build(BuildContext context) => Column(
        children: [
          for (final (index, i) in ingredients.indexed) ...[
            if (index > 0) const Divider(height: 1, thickness: 0.7),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 9),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      i.isUncertain ? tr('{n} (neisté)', {'n': i.name}) : i.name,
                      style: context.text.callout,
                    ),
                  ),
                  const SizedBox(width: Space.m),
                  Text(amountText(i), style: context.text.subhead.tabular),
                ],
              ),
            ),
          ],
        ],
      );
}
