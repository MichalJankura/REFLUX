import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/nutrition.dart';
import '../../../shared/widgets/food_picker.dart';
import '../data/food_csv_codec.dart';
import '../domain/food.dart';
import 'food_detail_sheet.dart';
import 'food_editor.dart';

class FoodsScreen extends ConsumerStatefulWidget {
  const FoodsScreen({super.key});

  @override
  ConsumerState<FoodsScreen> createState() => _FoodsScreenState();
}

enum _Scope { all, favourites, own }

class _FoodsScreenState extends ConsumerState<FoodsScreen> {
  String _query = '';
  FoodCategory? _category;
  _Scope _scope = _Scope.all;

  Future<void> _import() async {
    try {
      final bytes = await ref
          .read(fileExchangeProvider)
          .pick(extensions: const ['csv'], maxBytes: 10 * 1024 * 1024);
      if (bytes == null || !mounted) return;
      final result = FoodCsvCodec.decode(
        utf8.decode(bytes, allowMalformed: true),
        isCustom: true,
        source: tr('Import CSV'),
        confidence: DataConfidence.user,
      );
      final confirmed = await showAppDialog<bool>(context, (_) => _ImportDialog(result));
      if (confirmed != true) return;
      await runWithFeedback(
        () => ref.read(foodRepositoryProvider).saveFoods(result.foods),
        success: tr('Importované potraviny: {n}.', {'n': result.foods.length}),
      );
    } catch (e) {
      showAppMessage(tr(userMessageFor(e)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final foods = ref.watch(foodsProvider);
    return AppPage(
      title: tr('Potraviny'),
      maxWidth: 900,
      actions: [
        AppIconButton(
          icon: Icons.upload_file_rounded,
          tooltip: tr('Importovať z CSV'),
          onPressed: _import,
        ),
        AppIconButton(
          icon: Icons.add_rounded,
          tooltip: tr('Nová potravina'),
          filled: true,
          onPressed: () => showFoodEditor(context),
        ),
      ],
      slivers: [
        SliverToBoxAdapter(child: _filters()),
        if (foods.value case final all?)
          _list(all)
        else
          SliverToBoxAdapter(
            child: AsyncView(value: foods, builder: (_) => const SizedBox.shrink()),
          ),
      ],
    );
  }

  Widget _filters() => Padding(
        padding: const EdgeInsets.only(bottom: Space.l),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppSearchField(
              hint: tr('Hľadať potravinu'),
              onChanged: (v) => setState(() => _query = v),
            ),
            const SizedBox(height: Space.m),
            AppSegmentedControl(
              segments: {
                _Scope.all: tr('Všetky'),
                _Scope.favourites: tr('Obľúbené'),
                _Scope.own: tr('Vlastné'),
              },
              selected: _scope,
              onChanged: (s) => setState(() => _scope = s),
            ),
            const SizedBox(height: Space.m),
            AppChipRow(
              children: [
                for (final c in FoodCategory.values)
                  AppChip(
                    label: c.label,
                    selected: _category == c,
                    onTap: () => setState(() => _category = _category == c ? null : c),
                  ),
              ],
            ),
          ],
        ),
      );

  Widget _list(List<Food> all) {
    final scoped = [
      for (final f in all)
        if ((_category == null || f.category == _category) &&
            switch (_scope) {
              _Scope.all => true,
              _Scope.favourites => f.isFavorite,
              _Scope.own => f.isCustom,
            })
          f,
    ];
    final results = searchFoods(scoped, _query);
    if (results.isEmpty) {
      return SliverToBoxAdapter(
        child: AppEmptyState(
          icon: Icons.eco_outlined,
          title: switch (_scope) {
            _Scope.own when _query.isEmpty => tr('Zatiaľ žiadne vlastné potraviny'),
            _Scope.favourites when _query.isEmpty => tr('Zatiaľ nič obľúbené'),
            _ => tr('Potravina sa nenašla'),
          },
          message: tr('Môžeš si ju pridať s údajmi z obalu.'),
          actionLabel: tr('Pridať potravinu'),
          onAction: () => showFoodEditor(context, name: _query.trim()),
        ),
      );
    }
    final c = context.colors;
    return DecoratedSliver(
      decoration: BoxDecoration(color: c.surface, borderRadius: BorderRadius.circular(Radii.l)),
      sliver: SliverList.separated(
        itemCount: results.length,
        separatorBuilder: (_, _) => const Divider(height: 1, thickness: 0.7, indent: Space.l),
        itemBuilder: (context, i) => _FoodRow(results[i]),
      ),
    );
  }
}

class _FoodRow extends ConsumerWidget {
  const _FoodRow(this.food);

  final Food food;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kcal = food.nutrition[Nutrient.kcal];
    return AppListRow(
      title: food.name,
      subtitle: [
        food.category.label,
        if (kcal != null) '${Fmt.number(kcal, decimals: 0)} kcal ${food.basis.label}',
        if (food.traits.isNotEmpty) food.traits.map((t) => t.label.toLowerCase()).join(', '),
      ].join(' · '),
      onTap: () => showFoodDetail(context, food.id),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (food.isCustom) AppBadge(tr('Vlastná'), tone: BadgeTone.info),
          AppIconButton(
            icon: food.isFavorite ? Icons.star_rounded : Icons.star_border_rounded,
            tooltip: food.isFavorite ? tr('Odobrať z obľúbených') : tr('Pridať k obľúbeným'),
            color: food.isFavorite ? context.colors.warning : context.colors.label3,
            onPressed: () => runWithFeedback(() => ref
                .read(foodRepositoryProvider)
                .setFavorite(food.id, isFavorite: !food.isFavorite)),
          ),
        ],
      ),
    );
  }
}

class _ImportDialog extends StatelessWidget {
  const _ImportDialog(this.result);

  final FoodCsvResult result;

  @override
  Widget build(BuildContext context) => AppDialog(
        title: tr('Import potravín'),
        actions: [
          AppButton(
            label: tr('Zrušiť'),
            style: AppButtonStyle.secondary,
            onPressed: () => Navigator.pop(context, false),
          ),
          if (result.foods.isNotEmpty)
            AppButton(label: tr('Importovať'), onPressed: () => Navigator.pop(context, true)),
        ],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tr('Pripravené potraviny: {n}. Pridajú sa medzi vlastné.',
                  {'n': result.foods.length}),
              style: context.text.callout,
            ),
            if (result.errors.isNotEmpty) ...[
              const SizedBox(height: Space.m),
              Text(tr('Preskočené riadky'), style: context.text.headline),
              for (final e in result.errors.take(8)) Text(e, style: context.text.footnote),
              if (result.errors.length > 8)
                Text(
                  tr('a ďalšie: {n}', {'n': result.errors.length - 8}),
                  style: context.text.footnote,
                ),
            ],
          ],
        ),
      );
}
