import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../app/unsaved_changes.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/ingredient.dart';
import '../../../shared/widgets/ingredient_list_editor.dart';
import '../../../shared/widgets/nutrition_panel.dart';
import '../../../shared/widgets/photo.dart';
import '../../food_intelligence/presentation/assessment_panel.dart';
import '../../recipes/presentation/recipe_picker.dart';
import '../domain/meal.dart';
import '../domain/meal_factory.dart';

class MealEditorScreen extends ConsumerStatefulWidget {
  const MealEditorScreen({this.initial, super.key});

  /// An existing entry, or a prefilled one that is not saved yet.
  final Meal? initial;

  @override
  ConsumerState<MealEditorScreen> createState() => _MealEditorScreenState();
}

class _MealEditorScreenState extends ConsumerState<MealEditorScreen> {
  final _form = GlobalKey<FormState>();
  late Meal _meal = widget.initial ?? MealFactory.blank();
  late final _name = TextEditingController(text: _meal.name);
  late final _notes = TextEditingController(text: _meal.notes);
  late final bool _isNew =
      !(ref.read(mealsProvider).value?.any((m) => m.id == _meal.id) ?? false);
  late bool _categoryPicked = !_isNew || widget.initial != null;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    UnsavedChanges.isDirty = false;
  }

  @override
  void dispose() {
    _name.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _change(Meal meal) {
    UnsavedChanges.isDirty = true;
    setState(() => _meal = meal);
  }

  /// Uses the ingredients when no name was typed, so logging stays quick.
  String get _effectiveName {
    final typed = _name.text.trim();
    if (typed.isNotEmpty) return typed;
    return _meal.ingredients.take(3).map((i) => i.name).join(', ');
  }

  void _applyTemplate(Meal template) {
    _name.text = template.name;
    _change(Meal(
      id: _meal.id,
      name: template.name,
      consumedAt: _meal.consumedAt,
      category: _meal.category,
      ingredients: template.ingredients,
      portionSize: template.portionSize,
      preparationMethod: template.preparationMethod,
      photoPath: _meal.photoPath ?? template.photoPath,
      recipeId: template.recipeId,
      source: template.source,
      createdAt: _meal.createdAt,
      updatedAt: _meal.updatedAt,
    ));
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    final ok = await runWithFeedback(
      () => ref.read(mealRepositoryProvider).saveMeal(_meal.copyWith(
            name: _effectiveName,
            notes: _notes.text.trim(),
            updatedAt: DateTime.now(),
          )),
      success: _isNew ? tr('Jedlo je zapísané v denníku.') : tr('Zmeny sú uložené.'),
    );
    if (!mounted) return;
    setState(() => _saving = false);
    if (ok) {
      UnsavedChanges.isDirty = false;
      AppPage.goBack(context, Routes.diary);
    }
  }

  @override
  Widget build(BuildContext context) => Form(
        key: _form,
        child: AppPage(
          title: _isNew ? tr('Nové jedlo') : tr('Upraviť jedlo'),
          isDetail: true,
          fallbackRoute: Routes.diary,
          bottomBar: Row(
            children: [
              Expanded(
                child: AppButton(
                  label: _isNew ? tr('Zapísať do denníka') : tr('Uložiť zmeny'),
                  icon: Icons.check_rounded,
                  isLoading: _saving,
                  onPressed: _save,
                ),
              ),
            ],
          ),
          children: [
            if (_isNew && widget.initial == null) _quickStart(),
            TwoPane(
              main: [_basics(), _composition(), _details()],
              side: [
                AppSection(
                  title: tr('Nutričné hodnoty'),
                  child: _meal.ingredients.isEmpty
                      ? Text(
                          tr('Zobrazia sa po pridaní potravín.'),
                          style: context.text.subhead,
                        )
                      : NutritionTable(_meal.nutritionalValues),
                ),
                if (_meal.ingredients.isNotEmpty)
                  AssessmentPanel(
                    ingredients: _meal.ingredients,
                    preparation: _meal.preparationMethod,
                  ),
              ],
            ),
          ],
        ),
      );

  Widget _quickStart() {
    final seen = <String>{};
    final recent = [
      for (final m in ref.watch(mealsProvider).value ?? const <Meal>[])
        if (seen.length < 6 && seen.add(m.name)) m,
    ];
    return AppSection(
      title: tr('Rýchly začiatok'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: Space.s,
            runSpacing: Space.s,
            children: [
              AppButton(
                label: tr('Vybrať recept'),
                icon: Icons.restaurant_rounded,
                style: AppButtonStyle.tinted,
                small: true,
                onPressed: () async {
                  final recipe = await showRecipePicker(context);
                  if (recipe != null) _applyTemplate(MealFactory.fromRecipe(recipe));
                },
              ),
              AppButton(
                label: tr('Naskenovať fotografiu'),
                icon: Icons.center_focus_strong_rounded,
                style: AppButtonStyle.tinted,
                small: true,
                onPressed: () => context.go(Routes.scanner),
              ),
            ],
          ),
          if (recent.isNotEmpty) ...[
            const SizedBox(height: Space.l),
            FieldLabel(tr('Zopakovať nedávne jedlo')),
            Wrap(
              spacing: Space.s,
              runSpacing: Space.s,
              children: [
                for (final m in recent)
                  AppChip(
                    label: m.name,
                    icon: Icons.replay_rounded,
                    onTap: () => _applyTemplate(MealFactory.repeat(m)),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _basics() => AppSection(
        title: tr('Základné údaje'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextField(
              controller: _name,
              label: tr('Názov jedla'),
              hint: tr('Napríklad ovsená kaša'),
              maxLength: 120,
              onChanged: (_) => UnsavedChanges.isDirty = true,
              validator: (_) => _effectiveName.isEmpty
                  ? tr('Zadaj názov alebo pridaj aspoň jednu potravinu.')
                  : null,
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
                    selected: _meal.category == c,
                    onTap: () {
                      _categoryPicked = true;
                      _change(_meal.copyWith(category: c));
                    },
                  ),
              ],
            ),
            const SizedBox(height: Space.l),
            AppDatePicker(
              label: tr('Dátum a čas'),
              value: _meal.consumedAt,
              onChanged: (d) => _change(_meal.copyWith(
                consumedAt: d,
                category: _categoryPicked ? null : MealCategory.forTime(d),
              )),
            ),
          ],
        ),
      );

  Widget _composition() => AppSection(
        title: tr('Zloženie'),
        subtitle: _meal.ingredients.isEmpty
            ? tr('Nepovinné, ale vďaka nemu fungujú nutričné hodnoty a súvislosti.')
            : null,
        child: IngredientListEditor(
          ingredients: _meal.ingredients,
          canBeUncertain: true,
          onChanged: (List<Ingredient> items) => _change(_meal.copyWith(ingredients: items)),
        ),
      );

  Widget _details() => AppSection(
        title: tr('Podrobnosti'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FieldLabel(tr('Veľkosť porcie')),
            AppSegmentedControl(
              segments: {for (final p in PortionSize.values) p: p.label},
              selected: _meal.portionSize,
              onChanged: (p) => _change(_meal.copyWith(portionSize: p)),
            ),
            const SizedBox(height: Space.l),
            FieldLabel(tr('Spôsob prípravy')),
            Wrap(
              spacing: Space.s,
              runSpacing: Space.s,
              children: [
                for (final p in PreparationMethod.values)
                  AppChip(
                    label: p.label,
                    selected: _meal.preparationMethod == p,
                    onTap: () => _change(_meal.copyWith(
                      preparationMethod: () => _meal.preparationMethod == p ? null : p,
                    )),
                  ),
              ],
            ),
            const SizedBox(height: Space.l),
            AppTextField(
              controller: _notes,
              label: tr('Poznámka'),
              hint: tr('Napríklad jedla som rýchlo'),
              maxLines: 4,
              maxLength: 1000,
              onChanged: (_) => UnsavedChanges.isDirty = true,
            ),
            const SizedBox(height: Space.l),
            PhotoField(
              name: _meal.photoPath,
              onChanged: (name) => _change(_meal.copyWith(photoPath: () => name)),
            ),
          ],
        ),
      );
}
