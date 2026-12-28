import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/text_search.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/food_enums.dart';
import '../../../shared/widgets/photo.dart';
import '../domain/recipe.dart';
import 'recipe_card.dart';

/// Lets the user pick a recipe. Recipes suited to [slot] come first.
Future<Recipe?> showRecipePicker(BuildContext context, {MealCategory? slot}) =>
    showAppSheet<Recipe>(context, (_) => _RecipePicker(slot: slot));

class _RecipePicker extends ConsumerStatefulWidget {
  const _RecipePicker({this.slot});

  final MealCategory? slot;

  @override
  ConsumerState<_RecipePicker> createState() => _RecipePickerState();
}

class _RecipePickerState extends ConsumerState<_RecipePicker> {
  String _query = '';

  int _rank(Recipe r) =>
      (widget.slot != null && r.category.suitableFor.contains(widget.slot) ? 0 : 2) +
      (r.userData.isFavorite ? 0 : 1);

  @override
  Widget build(BuildContext context) => AppBottomSheet(
        title: tr('Vybrať recept'),
        scrollable: false,
        child: AsyncView(
          value: ref.watch(recipesProvider),
          builder: (all) {
            final items = all
                .where((r) =>
                    matchesQuery(_query, [r.title, for (final i in r.ingredients) i.name]))
                .toList()
              ..sort((a, b) {
                final rank = _rank(a).compareTo(_rank(b));
                return rank != 0
                    ? rank
                    : normalizeText(a.title).compareTo(normalizeText(b.title));
              });
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(Space.xl, Space.xs, Space.xl, Space.m),
                  child: AppSearchField(
                    hint: tr('Hľadať recept alebo ingredienciu'),
                    onChanged: (v) => setState(() => _query = v),
                  ),
                ),
                Expanded(
                  child: items.isEmpty
                      ? AppEmptyState(
                          icon: Icons.search_off_rounded,
                          title: tr('Nič sa nenašlo'),
                          message: tr('Skús iný názov.'),
                        )
                      : ListView.builder(
                          itemCount: items.length,
                          itemBuilder: (context, i) => AppListRow(
                            padding: const EdgeInsets.symmetric(
                              horizontal: Space.xl,
                              vertical: 8,
                            ),
                            leading: AppPhoto(
                              name: items[i].imagePath,
                              width: 44,
                              height: 44,
                              placeholder: recipeIcon(items[i].category),
                            ),
                            title: items[i].title,
                            subtitle: recipeMeta(items[i]),
                            onTap: () => Navigator.pop(context, items[i]),
                          ),
                        ),
                ),
              ],
            );
          },
        ),
      );
}
