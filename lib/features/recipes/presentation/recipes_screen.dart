import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/text_search.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/recipe.dart';
import '../domain/recipe_filter.dart';
import 'recipe_card.dart';
import 'recipe_filter_sheet.dart';

class RecipesScreen extends ConsumerStatefulWidget {
  const RecipesScreen({super.key});

  @override
  ConsumerState<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends ConsumerState<RecipesScreen> {
  RecipeFilter _filter = const RecipeFilter();

  @override
  Widget build(BuildContext context) {
    final recipes = ref.watch(recipesProvider);
    return AppPage(
      title: tr('Recepty'),
      actions: [
        AppIconButton(
          icon: _filter.activeLimits > 0 ? Icons.filter_alt_rounded : Icons.filter_alt_outlined,
          tooltip: tr('Filtre'),
          filled: _filter.activeLimits > 0,
          onPressed: () async {
            final result = await showRecipeFilter(context, _filter);
            if (result != null) setState(() => _filter = result);
          },
        ),
        AppIconButton(
          icon: Icons.add_rounded,
          tooltip: tr('Nový recept'),
          filled: true,
          onPressed: () => context.push(Routes.recipeEdit),
        ),
      ],
      slivers: [
        SliverToBoxAdapter(child: _controls()),
        if (recipes.value case final all?)
          _grid(all.where(_filter.matches).toList()
            ..sort((a, b) => normalizeText(a.title).compareTo(normalizeText(b.title))))
        else
          SliverToBoxAdapter(
            child: AsyncView(value: recipes, builder: (_) => const SizedBox.shrink()),
          ),
      ],
    );
  }

  Widget _controls() => Padding(
        padding: const EdgeInsets.only(bottom: Space.l),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppSearchField(
              hint: tr('Hľadať recept alebo ingredienciu'),
              onChanged: (v) => setState(() => _filter = _filter.copyWith(query: v)),
            ),
            const SizedBox(height: Space.m),
            AppSegmentedControl(
              segments: {
                RecipeScope.all: tr('Všetky'),
                RecipeScope.favourites: tr('Obľúbené'),
                RecipeScope.own: tr('Vlastné'),
              },
              selected: _filter.scope,
              onChanged: (s) => setState(() => _filter = _filter.copyWith(scope: s)),
            ),
            const SizedBox(height: Space.m),
            AppChipRow(
              children: [
                for (final c in RecipeCategory.values)
                  AppChip(
                    label: c.label,
                    selected: _filter.category == c,
                    onTap: () => setState(() => _filter = _filter.copyWith(
                          category: () => _filter.category == c ? null : c,
                        )),
                  ),
                if (_filter.activeLimits > 0)
                  AppChip(
                    label: tr('Zrušiť filtre ({n})', {'n': _filter.activeLimits}),
                    icon: Icons.close_rounded,
                    selected: true,
                    onTap: () => setState(() => _filter = RecipeFilter(
                          query: _filter.query,
                          scope: _filter.scope,
                          category: _filter.category,
                        )),
                  ),
              ],
            ),
          ],
        ),
      );

  Widget _grid(List<Recipe> items) {
    if (items.isEmpty) {
      final ownEmpty = _filter.scope == RecipeScope.own && _filter.query.isEmpty;
      return SliverToBoxAdapter(
        child: AppEmptyState(
          icon: Icons.restaurant_rounded,
          title: ownEmpty ? tr('Zatiaľ žiadne vlastné recepty') : tr('Žiadny recept nevyhovuje'),
          message: ownEmpty
              ? tr('Vytvor si vlastný alebo si skopíruj niektorý z ponuky.')
              : tr('Skús iné hľadanie alebo uvoľni niektorý filter.'),
          actionLabel: tr('Nový recept'),
          onAction: () => context.push(Routes.recipeEdit),
        ),
      );
    }
    return SliverGrid.builder(
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 440,
        // Grows with the system text size.
        mainAxisExtent: math.max(112, MediaQuery.textScalerOf(context).scale(112)),
        mainAxisSpacing: Space.m,
        crossAxisSpacing: Space.m,
      ),
      itemCount: items.length,
      itemBuilder: (context, i) => RecipeCard(items[i]),
    );
  }
}
