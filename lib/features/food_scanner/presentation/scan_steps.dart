import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/navigation.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/widgets/food_picker.dart';
import '../../../shared/widgets/ingredient_list_editor.dart';
import '../../../shared/widgets/nutrition_panel.dart';
import '../../../shared/widgets/photo.dart';
import '../../food_diary/domain/meal.dart';
import '../../food_intelligence/presentation/assessment_panel.dart';
import '../../food_intelligence/presentation/personal_observations_panel.dart';
import '../../recipes/domain/recipe.dart';
import '../../recipes/presentation/recipe_picker.dart';
import '../domain/food_recognition.dart';
import 'scan_controller.dart';

/// Back and forward buttons of the steps after the analysis.
class ScanStepBar extends ConsumerStatefulWidget {
  const ScanStepBar({super.key});

  @override
  ConsumerState<ScanStepBar> createState() => _ScanStepBarState();
}

class _ScanStepBarState extends ConsumerState<ScanStepBar> {
  bool _saving = false;

  Future<void> _save() async {
    setState(() => _saving = true);
    String? id;
    await runWithFeedback(
      () async => id = await ref.read(scanControllerProvider.notifier).save(),
      success: tr('Jedlo je zapísané v denníku.'),
    );
    if (!mounted) return;
    setState(() => _saving = false);
    if (id case final saved?) context.push(Routes.meal(saved));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(scanControllerProvider);
    final controller = ref.read(scanControllerProvider.notifier);
    final hasName = state.meal?.name.trim().isNotEmpty ?? false;
    final isLast = state.step == ScanStep.save;
    return Row(
      children: [
        AppButton(
          label: tr('Späť'),
          style: AppButtonStyle.secondary,
          onPressed: _saving ? null : controller.back,
        ),
        const SizedBox(width: Space.m),
        Expanded(
          child: AppButton(
            label: switch (state.step) {
              ScanStep.dish => tr('Potvrdiť jedlo'),
              ScanStep.save => tr('Uložiť do denníka'),
              _ => tr('Pokračovať'),
            },
            icon: isLast ? Icons.check_rounded : null,
            isLoading: _saving,
            onPressed: !hasName
                ? null
                : isLast
                    ? _save
                    : () => controller.goTo(ScanStep.values[state.step.index + 1]),
          ),
        ),
      ],
    );
  }
}

/// Coloured message with an icon, so it does not depend on colour alone.
class NoticeBox extends StatelessWidget {
  const NoticeBox({
    required this.icon,
    required this.text,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final IconData icon;
  final String text;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      padding: const EdgeInsets.all(Space.l),
      decoration: BoxDecoration(
        color: c.tint(c.warning),
        borderRadius: BorderRadius.circular(Radii.m),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: c.warning),
          const SizedBox(width: Space.m),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(text, style: context.text.callout),
                if (actionLabel != null) ...[
                  const SizedBox(height: Space.m),
                  AppButton(
                    label: actionLabel!,
                    small: true,
                    style: AppButtonStyle.secondary,
                    onPressed: onAction,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Shown whenever results come from the development stand-in.
class SimulationNotice extends StatelessWidget {
  const SimulationNotice({super.key});

  @override
  Widget build(BuildContext context) => NoticeBox(
        icon: Icons.science_rounded,
        text: tr('Vývojový režim: výsledky sú vymyslené a fotografia sa neanalyzuje.'),
      );
}

class DishStep extends ConsumerStatefulWidget {
  const DishStep({super.key});

  @override
  ConsumerState<DishStep> createState() => _DishStepState();
}

class _DishStepState extends ConsumerState<DishStep> {
  late final _name =
      TextEditingController(text: ref.read(scanControllerProvider).meal?.name ?? '');

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  static String _message(RecognitionCertainty certainty) => switch (certainty) {
        RecognitionCertainty.confident =>
          tr('Skontroluj návrh. Ak nesedí, vyber inú možnosť alebo napíš vlastný názov.'),
        RecognitionCertainty.uncertain =>
          tr('Model si nie je istý. Vyber možnosť, ktorá sedí, alebo napíš vlastný názov.'),
        RecognitionCertainty.unrecognized => tr(
            'Jedlo sa nepodarilo rozpoznať. Model ho nemusí poznať, alebo na fotografii nie je '
            'jedlo. Napíš názov alebo skús inú fotografiu.'),
      };

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(scanControllerProvider);
    final controller = ref.read(scanControllerProvider.notifier);
    final result = state.result;
    final predictions = result?.predictions ?? const <FoodPrediction>[];
    final certainty = result?.certainty;
    return TwoPane(
      main: [
        if (result?.isSimulated ?? false) const SimulationNotice(),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (certainty == RecognitionCertainty.unrecognized ||
                  certainty == RecognitionCertainty.uncertain)
                NoticeBox(icon: Icons.help_rounded, text: _message(certainty!))
              else if (certainty != null)
                Text(_message(certainty), style: context.text.callout),
              if (predictions.isNotEmpty) ...[
                const SizedBox(height: Space.l),
                if (certainty == RecognitionCertainty.unrecognized)
                  FieldLabel(tr('Slabé návrhy modelu')),
                for (final p in predictions)
                  _PredictionRow(
                    p,
                    selected: identical(p, state.selected),
                    onTap: () {
                      _name.text = p.localizedLabel;
                      controller.selectDish(p);
                    },
                  ),
                const SizedBox(height: Space.s),
                Text(
                  tr('Percentá sú odhad modelu, nie záruka správnosti.'),
                  style: context.text.footnote,
                ),
                const SizedBox(height: Space.l),
              ],
              AppTextField(
                controller: _name,
                label: predictions.isEmpty ? tr('Názov jedla') : tr('Názov jedla, môžeš ho zmeniť'),
                hint: tr('Napríklad kuracie s ryžou'),
                maxLength: 120,
                onChanged: controller.setName,
              ),
            ],
          ),
        ),
      ],
      side: [
        AppCard(
          padding: EdgeInsets.zero,
          child: AppPhoto(name: state.photo, height: 260, width: double.infinity, radius: 0),
        ),
      ],
    );
  }
}

class _PredictionRow extends StatelessWidget {
  const _PredictionRow(this.prediction, {required this.selected, required this.onTap});

  final FoodPrediction prediction;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final original =
        prediction.label == prediction.localizedLabel ? null : prediction.label;
    return Semantics(
      selected: selected,
      child: AppListRow(
        padding: const EdgeInsets.symmetric(horizontal: Space.xs, vertical: 8),
        leading: Icon(
          selected ? Icons.check_circle_rounded : Icons.circle_outlined,
          color: selected ? c.accent : c.label3,
        ),
        title: prediction.localizedLabel,
        subtitle: original,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(width: 72, child: AppProgressBar(value: prediction.confidence)),
            SizedBox(
              width: 48,
              child: Text(
                Fmt.percent(prediction.confidence),
                style: context.text.subhead.tabular,
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}

class IngredientsStep extends ConsumerWidget {
  const IngredientsStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meal = ref.watch(scanControllerProvider.select((s) => s.meal));
    if (meal == null) return const SizedBox.shrink();
    final controller = ref.read(scanControllerProvider.notifier);
    final suggestions = ref.watch(dishSuggestionsProvider);
    final uncertain = meal.ingredients.where((i) => i.isUncertain).length;

    Future<void> adopt(Recipe recipe) async {
      final servings = await _askServings(context, recipe);
      if (servings != null) controller.adoptRecipe(recipe, servings);
    }

    return TwoPane(
      main: [
        AppSection(
          title: tr('Čo si jedla?'),
          subtitle: tr('Model zloženie z fotografie nevidí. Pridaj, čo v jedle naozaj bolo.'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (uncertain > 0) ...[
                NoticeBox(
                  icon: Icons.help_rounded,
                  text: tr('Neisté položky: {n}. Potvrď ich, uprav množstvo alebo ich odstráň.',
                      {'n': uncertain}),
                  actionLabel: tr('Potvrdiť všetky'),
                  onAction: () => controller.setIngredients(
                    [for (final i in meal.ingredients) i.copyWith(isUncertain: false)],
                  ),
                ),
                const SizedBox(height: Space.m),
              ],
              IngredientListEditor(
                ingredients: meal.ingredients,
                canBeUncertain: true,
                onChanged: controller.setIngredients,
              ),
            ],
          ),
        ),
        AppSection(
          title: tr('Nepotvrdené návrhy'),
          subtitle: suggestions.isEmpty
              ? tr('K tomuto jedlu nemáme typické zloženie.')
              : tr('Jedlo „{n}“ obvykle obsahuje tieto potraviny. Pridaj len to, čo sedí.',
                  {'n': meal.name.trim()}),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (suggestions.foods.isNotEmpty)
                Wrap(
                  spacing: Space.s,
                  runSpacing: Space.s,
                  children: [
                    for (final food in suggestions.foods)
                      AppChip(
                        label: food.name,
                        icon: Icons.add_rounded,
                        onTap: () async {
                          final added = await showAmountSheet(
                            context,
                            food: food,
                            canBeUncertain: true,
                          );
                          if (added != null) {
                            controller.setIngredients([
                              ...?ref.read(scanControllerProvider).meal?.ingredients,
                              added,
                            ]);
                          }
                        },
                      ),
                  ],
                ),
              const SizedBox(height: Space.m),
              if (suggestions.recipe case final recipe?)
                AppButton(
                  label: tr('Prevziať z receptu {r}', {'r': recipe.title}),
                  small: true,
                  style: AppButtonStyle.tinted,
                  onPressed: () => adopt(recipe),
                ),
              const SizedBox(height: Space.s),
              AppButton(
                label: tr('Vybrať iný recept'),
                small: true,
                style: AppButtonStyle.secondary,
                onPressed: () async {
                  final recipe = await showRecipePicker(context);
                  if (recipe != null && context.mounted) await adopt(recipe);
                },
              ),
            ],
          ),
        ),
      ],
      side: [
        AppSection(
          title: tr('Príprava a porcia'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FieldLabel(tr('Spôsob prípravy')),
              Wrap(
                spacing: Space.s,
                runSpacing: Space.s,
                children: [
                  for (final p in PreparationMethod.values)
                    AppChip(
                      label: p.label,
                      selected: meal.preparationMethod == p,
                      onTap: () => controller.updateMeal(meal.copyWith(
                        preparationMethod: () => meal.preparationMethod == p ? null : p,
                      )),
                    ),
                ],
              ),
              const SizedBox(height: Space.l),
              FieldLabel(tr('Veľkosť porcie')),
              AppSegmentedControl(
                segments: {for (final p in PortionSize.values) p: p.label},
                selected: meal.portionSize,
                onChanged: (p) => controller.updateMeal(meal.copyWith(portionSize: p)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static Future<double?> _askServings(BuildContext context, Recipe recipe) =>
      showAppSheet<double>(context, maxWidth: 440, (_) => _ServingsSheet(recipe));
}

class _ServingsSheet extends StatefulWidget {
  const _ServingsSheet(this.recipe);

  final Recipe recipe;

  @override
  State<_ServingsSheet> createState() => _ServingsSheetState();
}

class _ServingsSheetState extends State<_ServingsSheet> {
  final _form = GlobalKey<FormState>();
  final _servings = TextEditingController(text: '1');

  @override
  void dispose() {
    _servings.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AppBottomSheet(
        title: tr('Koľko porcií si zjedla?'),
        footer: AppButton(
          label: tr('Pridať ako neisté'),
          expand: true,
          onPressed: () {
            if (_form.currentState!.validate()) {
              Navigator.pop(context, parseDecimal(_servings.text));
            }
          },
        ),
        child: Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: Space.s,
                children: [
                  for (final s in const ['0,5', '1', '1,5', '2'])
                    AppChip(
                      label: s,
                      selected: _servings.text == s,
                      onTap: () => setState(() => _servings.text = s),
                    ),
                ],
              ),
              const SizedBox(height: Space.m),
              AppTextField.number(
                controller: _servings,
                label: tr('Počet porcií'),
                min: 0.1,
                max: 20,
                required: true,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: Space.m),
              Text(
                tr('Zloženie je z receptu „{r}“, nie z fotografie. Každú položku potom potvrď '
                    'alebo odstráň.', {'r': widget.recipe.title}),
                style: context.text.footnote,
              ),
            ],
          ),
        ),
      );
}

class ProfileStep extends ConsumerWidget {
  const ProfileStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(scanControllerProvider);
    final meal = state.meal;
    if (meal == null) return const SizedBox.shrink();
    if (meal.ingredients.isEmpty) {
      return AppCard(
        child: AppEmptyState(
          icon: Icons.eco_outlined,
          title: tr('Bez ingrediencií'),
          message: tr('Bez zloženia sa nedajú vypočítať hodnoty ani vlastnosti jedla. Jedlo môžeš '
              'aj tak uložiť.'),
          actionLabel: tr('Doplniť zloženie'),
          onAction: () => ref.read(scanControllerProvider.notifier).goTo(ScanStep.ingredients),
        ),
      );
    }
    return TwoPane(
      main: [
        AssessmentPanel(ingredients: meal.ingredients, preparation: meal.preparationMethod),
        PersonalObservationsPanel(ingredients: meal.ingredients, dishName: meal.name),
      ],
      side: [
        AppSection(
          title: tr('Nutričné hodnoty'),
          child: NutritionTable(meal.nutritionalValues),
        ),
        _SourcesSection(state, meal),
      ],
    );
  }
}

/// Tells apart what is confirmed, guessed and calculated.
class _SourcesSection extends StatelessWidget {
  const _SourcesSection(this.state, this.meal);

  final ScanState state;
  final Meal meal;

  @override
  Widget build(BuildContext context) {
    final items = meal.ingredients;
    final uncertain = items.where((i) => i.isUncertain).length;
    final unknown = items.where((i) => i.foodId == null).length;
    final noAmount = items.where((i) => i.foodId != null && i.baseAmount == null).length;
    return AppSection(
      title: tr('Odkiaľ sú údaje'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (label, value) in [
            (
              tr('Jedlo'),
              state.selected == null
                  ? tr('názov si zadala ty')
                  : tr('návrh modelu, ktorý si potvrdila'),
            ),
            (
              tr('Ingrediencie'),
              tr('potvrdené: {a}, neisté: {b}', {'a': items.length - uncertain, 'b': uncertain}),
            ),
            (
              tr('Hodnoty'),
              unknown + noAmount == 0
                  ? tr('vypočítané z databázy potravín')
                  : tr('z databázy; bez údajov: {a}, bez množstva: {b}',
                      {'a': unknown, 'b': noAmount}),
            ),
          ])
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Text.rich(
                TextSpan(children: [
                  TextSpan(
                    text: '$label: ',
                    style: context.text.callout.copyWith(fontWeight: FontWeight.w600),
                  ),
                  TextSpan(text: value, style: context.text.callout),
                ]),
              ),
            ),
        ],
      ),
    );
  }
}

class SaveStep extends ConsumerWidget {
  const SaveStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meal = ref.watch(scanControllerProvider.select((s) => s.meal));
    if (meal == null) return const SizedBox.shrink();
    final controller = ref.read(scanControllerProvider.notifier);
    return TwoPane(
      main: [
        AppSection(
          title: tr('Základné údaje'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextField(
                initialValue: meal.name,
                label: tr('Názov jedla'),
                maxLength: 120,
                onChanged: controller.setName,
              ),
              const SizedBox(height: Space.l),
              FieldLabel(tr('Kategória')),
              Wrap(
                spacing: Space.s,
                runSpacing: Space.s,
                children: [
                  for (final c in MealCategory.values)
                    AppChip(
                      label: c.label,
                      selected: meal.category == c,
                      onTap: () => controller.updateMeal(meal.copyWith(category: c)),
                    ),
                ],
              ),
              const SizedBox(height: Space.l),
              AppDatePicker(
                label: tr('Dátum a čas'),
                value: meal.consumedAt,
                onChanged: (d) => controller.updateMeal(meal.copyWith(consumedAt: d)),
              ),
              const SizedBox(height: Space.l),
              AppTextField(
                initialValue: meal.notes,
                label: tr('Poznámka'),
                hint: tr('Napríklad jedla som rýchlo'),
                maxLines: 4,
                maxLength: 1000,
                onChanged: (text) => controller.updateMeal(
                  ref.read(scanControllerProvider).meal!.copyWith(notes: text),
                ),
              ),
            ],
          ),
        ),
      ],
      side: [
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppPhoto(name: meal.photoPath, height: 200, width: double.infinity, radius: 0),
              Padding(
                padding: const EdgeInsets.all(Space.l),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    NutritionHeadline(meal.nutritionalValues),
                    const SizedBox(height: Space.m),
                    if (meal.ingredients.isEmpty)
                      Text(tr('Bez ingrediencií'), style: context.text.footnote)
                    else
                      Text(
                        [
                          for (final i in meal.ingredients) '${i.name} (${amountText(i)})',
                        ].join(', '),
                        style: context.text.footnote,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
