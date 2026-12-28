import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../core/extensions/date_time_x.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/ids.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/ingredient.dart';
import '../../../shared/widgets/ingredient_list_editor.dart';
import '../../../shared/widgets/nutrition_panel.dart';
import '../../food_diary/domain/meal_factory.dart';
import '../../recipes/domain/recipe.dart';
import '../../recipes/presentation/recipe_picker.dart';
import '../domain/planned_meal.dart';

/// Adds a meal to the plan, or edits [planned].
Future<void> showPlannedMealEditor(
  BuildContext context, {
  PlannedMeal? planned,
  DateTime? day,
  MealCategory? category,
  Recipe? recipe,
  double servings = 1,
}) =>
    showAppSheet<void>(
      context,
      maxWidth: 600,
      (_) => _PlannedMealEditor(
        planned: planned,
        day: day,
        category: category,
        recipe: recipe,
        servings: servings,
      ),
    );

class _PlannedMealEditor extends ConsumerStatefulWidget {
  const _PlannedMealEditor({
    this.planned,
    this.day,
    this.category,
    this.recipe,
    required this.servings,
  });

  final PlannedMeal? planned;
  final DateTime? day;
  final MealCategory? category;
  final Recipe? recipe;
  final double servings;

  @override
  ConsumerState<_PlannedMealEditor> createState() => _PlannedMealEditorState();
}

class _PlannedMealEditorState extends ConsumerState<_PlannedMealEditor> {
  final _form = GlobalKey<FormState>();
  late DateTime _day =
      widget.planned?.day ?? widget.day ?? DateTime.now().startOfDay;
  late MealCategory _category = widget.planned?.category ??
      widget.category ??
      widget.recipe?.category.suitableFor.first ??
      MealCategory.lunch;
  late final _name =
      TextEditingController(text: widget.planned?.name ?? widget.recipe?.title);
  late final _notes = TextEditingController(text: widget.planned?.notes);
  late String? _recipeId = widget.planned?.recipeId ?? widget.recipe?.id;
  late double _servings = widget.planned?.servings ?? widget.servings;
  late List<Ingredient> _ingredients = widget.planned?.ingredients ??
      (widget.recipe == null ? const [] : _fromRecipe(widget.recipe!, widget.servings));
  bool _saving = false;

  static List<Ingredient> _fromRecipe(Recipe recipe, double servings) =>
      MealFactory.withNewIds(recipe.ingredients.scaled(servings / recipe.servings));

  @override
  void dispose() {
    _name.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _setServings(double value) => setState(() {
        _ingredients = _ingredients.scaled(value / _servings);
        _servings = value;
      });

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    final now = DateTime.now();
    final planned = PlannedMeal(
      id: widget.planned?.id ?? newId(),
      day: _day.startOfDay,
      category: _category,
      name: _name.text.trim(),
      recipeId: _recipeId,
      servings: _servings,
      ingredients: _ingredients,
      notes: _notes.text.trim(),
      consumedMealId: widget.planned?.consumedMealId,
      isDemo: widget.planned?.isDemo ?? false,
      createdAt: widget.planned?.createdAt ?? now,
      updatedAt: now,
    );
    final ok = await runWithFeedback(
      () => ref.read(plannerRepositoryProvider).savePlannedMeal(planned),
      success: tr('Naplánované: {d}, {c}', {
        'd': Fmt.relativeDay(_day),
        'c': _category.label.toLowerCase(),
      }),
    );
    if (!mounted) return;
    setState(() => _saving = false);
    if (ok) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) => AppBottomSheet(
        title: widget.planned == null ? tr('Naplánovať jedlo') : tr('Upraviť plán'),
        footer: AppButton(
          label: tr('Uložiť do plánu'),
          expand: true,
          isLoading: _saving,
          onPressed: _save,
        ),
        child: Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppButton(
                label: _recipeId == null ? tr('Vybrať recept') : tr('Zmeniť recept'),
                icon: Icons.restaurant_rounded,
                style: AppButtonStyle.tinted,
                onPressed: () async {
                  final recipe = await showRecipePicker(context, slot: _category);
                  if (recipe == null) return;
                  setState(() {
                    _recipeId = recipe.id;
                    _name.text = recipe.title;
                    _ingredients = _fromRecipe(recipe, _servings);
                  });
                },
              ),
              const SizedBox(height: Space.l),
              AppTextField(
                controller: _name,
                label: tr('Názov'),
                hint: tr('Alebo napíš vlastné jedlo'),
                maxLength: 120,
                validator: (v) => (v ?? '').trim().isEmpty
                    ? tr('Vyber recept alebo zadaj názov.')
                    : null,
              ),
              const SizedBox(height: Space.l),
              AppDatePicker(
                label: tr('Deň'),
                value: _day,
                withTime: false,
                allowFuture: true,
                onChanged: (d) => setState(() => _day = d),
              ),
              const SizedBox(height: Space.l),
              FieldLabel(tr('Časť dňa')),
              Wrap(
                spacing: Space.s,
                runSpacing: Space.s,
                children: [
                  for (final c in MealCategory.planner)
                    AppChip(
                      label: c.label,
                      selected: c == _category,
                      onTap: () => setState(() => _category = c),
                    ),
                ],
              ),
              const SizedBox(height: Space.l),
              FieldLabel(tr('Porcie')),
              Wrap(
                spacing: Space.s,
                runSpacing: Space.s,
                children: [
                  for (final n in {0.5, 1.0, 2.0, 3.0, 4.0, _servings})
                    AppChip(
                      label: Fmt.number(n),
                      selected: n == _servings,
                      onTap: () => _setServings(n),
                    ),
                ],
              ),
              const SizedBox(height: Space.l),
              FieldLabel(tr('Ingrediencie')),
              IngredientListEditor(
                ingredients: _ingredients,
                onChanged: (items) => setState(() => _ingredients = items),
              ),
              if (_ingredients.isNotEmpty) ...[
                const SizedBox(height: Space.l),
                NutritionHeadline(_ingredients.nutrition),
              ],
              const SizedBox(height: Space.l),
              AppTextField(
                controller: _notes,
                label: tr('Poznámka'),
                maxLines: 3,
                maxLength: 500,
              ),
            ],
          ),
        ),
      );
}
