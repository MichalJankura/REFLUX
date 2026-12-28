import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/ingredient.dart';
import '../../../shared/widgets/nutrition_panel.dart';
import '../../../shared/widgets/photo.dart';
import '../../food_diary/presentation/meal_detail_screen.dart' show IngredientTable;
import '../../food_intelligence/presentation/assessment_panel.dart';
import '../domain/recipe.dart';
import 'recipe_actions.dart';

class RecipeDetailScreen extends ConsumerStatefulWidget {
  const RecipeDetailScreen({required this.id, super.key});

  final String id;

  @override
  ConsumerState<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends ConsumerState<RecipeDetailScreen> {
  int? _servings;

  @override
  Widget build(BuildContext context) {
    final recipes = ref.watch(recipesProvider);
    final recipe = recipes.value?.where((r) => r.id == widget.id).firstOrNull;
    if (recipe == null) {
      return AppPage(
        title: tr('Recept'),
        isDetail: true,
        fallbackRoute: Routes.recipes,
        children: [
          if (recipes.isLoading)
            const AppLoadingState()
          else
            AppEmptyState(
              icon: Icons.restaurant_rounded,
              title: tr('Recept sa nenašiel'),
              message: tr('Pravdepodobne bol odstránený.'),
              actionLabel: tr('Späť na recepty'),
              onAction: () => context.go(Routes.recipes),
            ),
        ],
      );
    }
    final servings = _servings ?? recipe.servings;
    final own = recipe.userData;
    return AppPage(
      title: recipe.title,
      isDetail: true,
      fallbackRoute: Routes.recipes,
      actions: [
        AppIconButton(
          icon: own.isFavorite ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
          tooltip: own.isFavorite ? tr('Odobrať z obľúbených') : tr('Pridať k obľúbeným'),
          onPressed: () => RecipeActions.toggleFavourite(ref, recipe),
        ),
        Builder(
          builder: (button) => AppIconButton(
            icon: Icons.more_horiz_rounded,
            tooltip: tr('Ďalšie možnosti'),
            onPressed: () => showAppMenu(
              context,
              menuPositionBelow(button),
              RecipeActions.menu(context, ref, recipe),
            ),
          ),
        ),
      ],
      children: [
        TwoPane(
          main: [
            _header(recipe),
            AppSection(
              title: tr('Ingrediencie'),
              trailing: _ServingStepper(
                value: servings,
                onChanged: (v) => setState(() => _servings = v),
              ),
              child: recipe.ingredients.isEmpty
                  ? Text(tr('Recept nemá zadané ingrediencie.'), style: context.text.subhead)
                  : IngredientTable(recipe.ingredients.scaled(servings / recipe.servings)),
            ),
            AppSection(
              title: tr('Postup'),
              child: recipe.steps.isEmpty
                  ? Text(tr('Postup nie je zadaný.'), style: context.text.subhead)
                  : Column(
                      children: [
                        for (final (i, step) in recipe.steps.indexed)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: Space.s),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: 30,
                                  child: Text(
                                    '${i + 1}',
                                    style: context.text.headline.tabular
                                        .colored(context.colors.accent),
                                  ),
                                ),
                                Expanded(child: Text(step, style: context.text.body)),
                              ],
                            ),
                          ),
                      ],
                    ),
            ),
          ],
          side: [
            AppSection(
              title: tr('Na jednu porciu'),
              child: NutritionTable(recipe.nutritionPerServing),
            ),
            AssessmentPanel(
              ingredients: recipe.ingredientsPerServing,
              preparation: recipe.preparationMethod,
            ),
            _OwnNotes(recipe),
          ],
        ),
      ],
    );
  }

  Widget _header(Recipe recipe) => AppCard(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (recipe.imagePath != null)
              AppPhoto(name: recipe.imagePath, height: 240, width: double.infinity, radius: 0),
            Padding(
              padding: const EdgeInsets.all(Space.l + 2),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: Space.s,
                    runSpacing: Space.s,
                    children: [
                      AppBadge(recipe.category.label, tone: BadgeTone.info),
                      if (recipe.preparationMinutes != null)
                        AppBadge(
                          '${recipe.preparationMinutes} min',
                          icon: Icons.schedule_rounded,
                        ),
                      AppBadge(plural(recipe.servings, 'porcia', 'porcie', 'porcií')),
                      if (recipe.preparationMethod != null)
                        AppBadge(recipe.preparationMethod!.label),
                      if (recipe.isCustom)
                        AppBadge(tr('Vlastný recept'))
                      else
                        AppBadge(tr('Ukážkový recept'), tone: BadgeTone.warning),
                    ],
                  ),
                  if (recipe.description.isNotEmpty) ...[
                    const SizedBox(height: Space.m),
                    Text(recipe.description, style: context.text.body),
                  ],
                  if (recipe.rating != null) ...[
                    const SizedBox(height: Space.s),
                    Text(
                      tr('Ukážkové hodnotenie {r} z 5, nejde o hlasy skutočných ľudí.',
                          {'r': Fmt.number(recipe.rating)}),
                      style: context.text.footnote,
                    ),
                  ],
                  const SizedBox(height: Space.l),
                  Wrap(
                    spacing: Space.s,
                    runSpacing: Space.s,
                    children: [
                      AppButton(
                        label: tr('Zapísať do denníka'),
                        icon: Icons.menu_book_rounded,
                        small: true,
                        onPressed: () => RecipeActions.addToDiary(context, recipe),
                      ),
                      AppButton(
                        label: tr('Pridať do jedálnička'),
                        icon: Icons.calendar_month_rounded,
                        style: AppButtonStyle.tinted,
                        small: true,
                        onPressed: () => RecipeActions.addToPlan(context, recipe),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

class _ServingStepper extends StatelessWidget {
  const _ServingStepper({required this.value, required this.onChanged});

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIconButton(
            icon: Icons.remove_rounded,
            tooltip: tr('Menej porcií'),
            filled: true,
            size: 18,
            onPressed: value > 1 ? () => onChanged(value - 1) : null,
          ),
          SizedBox(
            width: 78,
            child: Text(
              plural(value, 'porcia', 'porcie', 'porcií'),
              style: context.text.callout.tabular,
              textAlign: TextAlign.center,
            ),
          ),
          AppIconButton(
            icon: Icons.add_rounded,
            tooltip: tr('Viac porcií'),
            filled: true,
            size: 18,
            onPressed: value < 50 ? () => onChanged(value + 1) : null,
          ),
        ],
      );
}

/// Private rating, like and note.
class _OwnNotes extends ConsumerStatefulWidget {
  const _OwnNotes(this.recipe);

  final Recipe recipe;

  @override
  ConsumerState<_OwnNotes> createState() => _OwnNotesState();
}

class _OwnNotesState extends ConsumerState<_OwnNotes> {
  late final _note = TextEditingController(text: widget.recipe.userData.note);

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<bool> _save(RecipeUserData data) =>
      RecipeActions.saveUserData(ref, widget.recipe, data);

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final data = widget.recipe.userData;
    final changed = _note.text.trim() != data.note;
    return AppSection(
      title: tr('Moje hodnotenie'),
      subtitle: tr('Vidíš ho len ty.'),
      trailing: AppIconButton(
        icon: data.isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
        tooltip: data.isLiked ? tr('Už sa mi nepáči') : tr('Páči sa mi'),
        color: data.isLiked ? c.danger : c.label3,
        onPressed: () => _save(data.copyWith(isLiked: !data.isLiked)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              for (var i = 1; i <= 5; i++)
                AppIconButton(
                  icon: i <= (data.rating ?? 0) ? Icons.star_rounded : Icons.star_border_rounded,
                  tooltip: tr('{n} z 5', {'n': i}),
                  color: i <= (data.rating ?? 0) ? c.warning : c.label3,
                  size: 26,
                  onPressed: () => _save(
                    data.copyWith(rating: () => data.rating == i ? null : i),
                  ),
                ),
            ],
          ),
          const SizedBox(height: Space.s),
          AppTextField(
            controller: _note,
            hint: tr('Vlastná poznámka'),
            maxLines: 4,
            maxLength: 1000,
            onChanged: (_) => setState(() {}),
          ),
          if (changed) ...[
            const SizedBox(height: Space.s),
            AppButton(
              label: tr('Uložiť poznámku'),
              small: true,
              style: AppButtonStyle.tinted,
              onPressed: () async {
                if (await _save(data.copyWith(note: _note.text.trim()))) {
                  showAppMessage(tr('Poznámka je uložená.'));
                }
              },
            ),
          ],
        ],
      ),
    );
  }
}
