import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/navigation.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/nutrition.dart';
import '../../../shared/widgets/photo.dart';
import '../domain/recipe.dart';
import 'recipe_actions.dart';

IconData recipeIcon(RecipeCategory category) => switch (category) {
      RecipeCategory.breakfast => Icons.free_breakfast_rounded,
      RecipeCategory.soup => Icons.soup_kitchen_rounded,
      RecipeCategory.main => Icons.dinner_dining_rounded,
      RecipeCategory.side => Icons.rice_bowl_rounded,
      RecipeCategory.snack => Icons.bakery_dining_rounded,
      RecipeCategory.dessert => Icons.cake_rounded,
      RecipeCategory.drink => Icons.local_drink_rounded,
    };

String recipeMeta(Recipe r) {
  final n = r.nutritionPerServing;
  final kcal = n[Nutrient.kcal];
  return [
    r.category.label,
    if (r.preparationMinutes != null) '${r.preparationMinutes} min',
    if (kcal != null)
      '${n.isPartial(Nutrient.kcal) ? 'min. ' : ''}${Fmt.number(kcal, decimals: 0)} kcal',
  ].join(' · ');
}

class RecipeCard extends ConsumerWidget {
  const RecipeCard(this.recipe, {super.key});

  final Recipe recipe;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    return AppCard(
      padding: const EdgeInsets.all(Space.m),
      semanticLabel: '${recipe.title}, ${recipeMeta(recipe)}',
      onTap: () => context.push(Routes.recipe(recipe.id)),
      onSecondaryTapAt: (p) =>
          showAppMenu(context, p, RecipeActions.menu(context, ref, recipe)),
      child: Row(
        children: [
          AppPhoto(
            name: recipe.imagePath,
            width: 78,
            height: 78,
            placeholder: recipeIcon(recipe.category),
          ),
          const SizedBox(width: Space.m),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  recipe.title,
                  style: context.text.headline,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  recipeMeta(recipe),
                  style: context.text.footnote,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (recipe.isCustom || recipe.userData.rating != null) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      if (recipe.isCustom) AppBadge(tr('Vlastný'), tone: BadgeTone.info),
                      if (recipe.userData.rating case final rating?) ...[
                        if (recipe.isCustom) const SizedBox(width: 6),
                        Icon(Icons.star_rounded, size: 15, color: c.warning),
                        Text(' $rating', style: context.text.caption),
                      ],
                    ],
                  ),
                ],
              ],
            ),
          ),
          AppIconButton(
            icon: recipe.userData.isFavorite
                ? Icons.bookmark_rounded
                : Icons.bookmark_border_rounded,
            tooltip: recipe.userData.isFavorite
                ? tr('Odobrať z obľúbených')
                : tr('Pridať k obľúbeným'),
            color: recipe.userData.isFavorite ? c.accent : c.label3,
            onPressed: () => RecipeActions.toggleFavourite(ref, recipe),
          ),
        ],
      ),
    );
  }
}
