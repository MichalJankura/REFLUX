import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../app/unsaved_changes.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/ids.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/models/ingredient.dart';
import '../../../shared/widgets/ingredient_list_editor.dart';
import '../../../shared/widgets/nutrition_panel.dart';
import '../../../shared/widgets/photo.dart';
import '../../food_intelligence/presentation/assessment_panel.dart';
import '../domain/recipe.dart';

class RecipeEditorScreen extends ConsumerStatefulWidget {
  const RecipeEditorScreen({this.initial, super.key});

  final Recipe? initial;

  @override
  ConsumerState<RecipeEditorScreen> createState() => _RecipeEditorScreenState();
}

class _RecipeEditorScreenState extends ConsumerState<RecipeEditorScreen> {
  final _form = GlobalKey<FormState>();
  late final Recipe? _initial = widget.initial;
  late final _title = TextEditingController(text: _initial?.title);
  late final _description = TextEditingController(text: _initial?.description);
  late final _servings = TextEditingController(text: '${_initial?.servings ?? 2}');
  late final _minutes = TextEditingController(text: _initial?.preparationMinutes?.toString());
  late final List<TextEditingController> _steps = [
    for (final s in _initial?.steps ?? const ['']) TextEditingController(text: s),
  ];
  late RecipeCategory _category = _initial?.category ?? RecipeCategory.main;
  late PreparationMethod? _method = _initial?.preparationMethod;
  late List<Ingredient> _ingredients = _initial?.ingredients ?? const [];
  late String? _photo = _initial?.imagePath;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    UnsavedChanges.isDirty = false;
  }

  @override
  void dispose() {
    for (final c in [_title, _description, _servings, _minutes, ..._steps]) {
      c.dispose();
    }
    super.dispose();
  }

  void _edit(VoidCallback change) {
    UnsavedChanges.isDirty = true;
    setState(change);
  }

  void _dirty(String _) => UnsavedChanges.isDirty = true;

  int get _servingCount => (int.tryParse(_servings.text) ?? 1).clamp(1, 50);

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    if (_ingredients.isEmpty) {
      showAppMessage(tr('Pridaj aspoň jednu ingredienciu.'));
      return;
    }
    setState(() => _saving = true);
    final now = DateTime.now();
    final recipe = Recipe(
      id: _initial?.id ?? newId(),
      title: _title.text.trim(),
      description: _description.text.trim(),
      imagePath: _photo,
      ingredients: _ingredients,
      steps: [
        for (final s in _steps)
          if (s.text.trim().isNotEmpty) s.text.trim(),
      ],
      preparationMinutes: int.tryParse(_minutes.text.trim()),
      preparationMethod: _method,
      servings: _servingCount,
      category: _category,
      author: _initial?.author ?? '',
      userData: _initial?.userData ?? const RecipeUserData(),
      createdAt: _initial?.createdAt ?? now,
      updatedAt: now,
    );
    final ok = await runWithFeedback(
      () => ref.read(recipeRepositoryProvider).saveRecipe(recipe),
      success: tr('Recept je uložený.'),
    );
    if (!mounted) return;
    setState(() => _saving = false);
    if (!ok) return;
    UnsavedChanges.isDirty = false;
    if (_initial == null) {
      context.pushReplacement(Routes.recipe(recipe.id));
    } else {
      AppPage.goBack(context, Routes.recipes);
    }
  }

  @override
  Widget build(BuildContext context) {
    final perServing = _ingredients.scaled(1 / _servingCount);
    return Form(
      key: _form,
      child: AppPage(
        title: _initial == null ? tr('Nový recept') : tr('Upraviť recept'),
        isDetail: true,
        fallbackRoute: Routes.recipes,
        bottomBar: AppButton(
          label: tr('Uložiť recept'),
          icon: Icons.check_rounded,
          expand: true,
          isLoading: _saving,
          onPressed: _save,
        ),
        children: [
          TwoPane(
            main: [_basics(), _composition(), _stepsSection()],
            side: [
              AppSection(
                title: tr('Fotografia'),
                child: PhotoField(name: _photo, onChanged: (v) => _edit(() => _photo = v)),
              ),
              AppSection(
                title: tr('Na jednu porciu'),
                child: _ingredients.isEmpty
                    ? Text(
                        tr('Zobrazí sa po pridaní ingrediencií.'),
                        style: context.text.subhead,
                      )
                    : NutritionTable(perServing.nutrition),
              ),
              if (_ingredients.isNotEmpty)
                AssessmentPanel(ingredients: perServing, preparation: _method),
            ],
          ),
        ],
      ),
    );
  }

  Widget _basics() => AppSection(
        title: tr('Základné údaje'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: Space.l,
          children: [
            AppTextField(
              controller: _title,
              label: tr('Názov'),
              maxLength: 120,
              onChanged: _dirty,
              validator: (v) => (v ?? '').trim().isEmpty ? tr('Zadaj názov receptu.') : null,
            ),
            AppTextField(
              controller: _description,
              label: tr('Krátky popis'),
              maxLines: 3,
              maxLength: 500,
              onChanged: _dirty,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: AppTextField.number(
                    controller: _servings,
                    label: tr('Počet porcií'),
                    min: 1,
                    max: 50,
                    required: true,
                    decimal: false,
                    onChanged: (_) => _edit(() {}),
                  ),
                ),
                const SizedBox(width: Space.m),
                Expanded(
                  child: AppTextField.number(
                    controller: _minutes,
                    label: tr('Čas prípravy'),
                    unit: 'min',
                    min: 1,
                    max: 2880,
                    decimal: false,
                    onChanged: _dirty,
                  ),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FieldLabel(tr('Kategória')),
                Wrap(
                  spacing: Space.s,
                  runSpacing: Space.s,
                  children: [
                    for (final c in RecipeCategory.values)
                      AppChip(
                        label: c.label,
                        selected: c == _category,
                        onTap: () => _edit(() => _category = c),
                      ),
                  ],
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FieldLabel(tr('Spôsob prípravy')),
                Wrap(
                  spacing: Space.s,
                  runSpacing: Space.s,
                  children: [
                    for (final p in PreparationMethod.values)
                      AppChip(
                        label: p.label,
                        selected: p == _method,
                        onTap: () => _edit(() => _method = p == _method ? null : p),
                      ),
                  ],
                ),
              ],
            ),
          ],
        ),
      );

  Widget _composition() => AppSection(
        title: tr('Ingrediencie'),
        subtitle: tr('Množstvá zadaj pre všetky porcie spolu.'),
        child: IngredientListEditor(
          ingredients: _ingredients,
          onChanged: (items) => _edit(() => _ingredients = items),
        ),
      );

  Widget _stepsSection() => AppSection(
        title: tr('Postup'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, step) in _steps.indexed)
              Padding(
                key: ObjectKey(step),
                padding: const EdgeInsets.only(bottom: Space.m),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: AppTextField(
                        controller: step,
                        label: tr('Krok {n}', {'n': i + 1}),
                        maxLines: 5,
                        maxLength: 1000,
                        onChanged: _dirty,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 22),
                      child: Column(
                        children: [
                          AppIconButton(
                            icon: Icons.arrow_upward_rounded,
                            tooltip: tr('Posunúť vyššie'),
                            size: 18,
                            onPressed: i == 0
                                ? null
                                : () => _edit(() => _steps.insert(i - 1, _steps.removeAt(i))),
                          ),
                          AppIconButton(
                            icon: Icons.close_rounded,
                            tooltip: tr('Odstrániť krok {n}', {'n': i + 1}),
                            color: context.colors.label2,
                            size: 18,
                            onPressed: () => _edit(() => _steps.removeAt(i)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            AppButton(
              label: tr('Pridať krok'),
              icon: Icons.add_rounded,
              style: AppButtonStyle.tinted,
              onPressed: () => _edit(() => _steps.add(TextEditingController())),
            ),
          ],
        ),
      );
}
