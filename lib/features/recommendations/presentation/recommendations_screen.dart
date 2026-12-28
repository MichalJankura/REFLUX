import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/widgets/widgets.dart';
import '../domain/recommendation.dart';

class RecommendationsScreen extends ConsumerWidget {
  const RecommendationsScreen({super.key});

  static (String, IconData) _section(RecommendationKind kind) => switch (kind) {
        RecommendationKind.needsData => (tr('Osobné súvislosti'), Icons.hourglass_top_rounded),
        RecommendationKind.observation => (tr('Osobné súvislosti'), Icons.insights_rounded),
        RecommendationKind.alternative => (tr('Čo vyskúšať namiesto'), Icons.swap_horiz_rounded),
        RecommendationKind.recipe => (tr('Recepty pre teba'), Icons.restaurant_rounded),
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repository = ref.read(recommendationRepositoryProvider);
    final dismissed = ref.watch(dismissedRecommendationsProvider).value ?? const <String>{};
    return AppPage(
      title: tr('Odporúčania'),
      children: [
        Text(
          tr('Vychádzajú z tvojich záznamov a profilu. Pri každom vidíš, prečo sa zobrazilo. '
              'Nie sú to lekárske rady a súvis v čase nedokazuje príčinu.'),
          style: context.text.subhead,
        ),
        AsyncView(
          value: ref.watch(recommendationEngineProvider),
          builder: (engine) {
            final visible = [
              for (final r in engine.build())
                if (!dismissed.contains(r.key)) r,
            ];
            final groups = <String, List<Recommendation>>{};
            for (final r in visible) {
              groups.putIfAbsent(_section(r.kind).$1, () => []).add(r);
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (visible.isEmpty)
                  AppEmptyState(
                    icon: Icons.lightbulb_outline_rounded,
                    title: tr('Momentálne tu nič nie je'),
                    message: tr('Odporúčania si skryla alebo pre ne nie je dosť údajov.'),
                  ),
                if (engine.hasEnoughData && engine.observations.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: Space.l),
                    child: AppCard(
                      child: Text(
                        tr('V posledných týždňoch sa neukázal žiadny výrazný opakovaný súvis '
                            'medzi vlastnosťami jedál a ťažkosťami.'),
                        style: context.text.callout,
                      ),
                    ),
                  ),
                for (final MapEntry(key: title, value: items) in groups.entries) ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(Space.xs, Space.m, 0, Space.m),
                    child: Semantics(
                      header: true,
                      child: Text(title, style: context.text.title2),
                    ),
                  ),
                  ResponsiveGrid(
                    children: [
                      for (final r in items)
                        _Card(
                          r,
                          icon: _section(r.kind).$2,
                          onHide: r.kind == RecommendationKind.needsData
                              ? null
                              : () => runWithFeedback(() => repository.dismiss(r.key)),
                        ),
                    ],
                  ),
                  const SizedBox(height: Space.l),
                ],
                if (dismissed.isNotEmpty)
                  Center(
                    child: AppButton(
                      label: tr('Obnoviť skryté odporúčania'),
                      style: AppButtonStyle.plain,
                      small: true,
                      onPressed: () => runWithFeedback(repository.restoreAll),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _Card extends StatelessWidget {
  const _Card(this.item, {required this.icon, required this.onHide});

  final Recommendation item;
  final IconData icon;
  final VoidCallback? onHide;

  @override
  Widget build(BuildContext context) => AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconTile(icon),
                const SizedBox(width: Space.m),
                Expanded(child: Text(item.title, style: context.text.headline)),
                if (onHide != null)
                  AppIconButton(
                    icon: Icons.close_rounded,
                    tooltip: tr('Skryť odporúčanie'),
                    color: context.colors.label3,
                    size: 18,
                    onPressed: onHide,
                  ),
              ],
            ),
            const SizedBox(height: Space.m),
            if (item.body.isNotEmpty) Text(item.body, style: context.text.callout),
            const SizedBox(height: Space.m),
            Text(tr('Prečo to vidíš'), style: context.text.caption),
            const SizedBox(height: 2),
            for (final reason in item.reasons)
              Padding(
                padding: const EdgeInsets.only(top: 3),
                child: Text('•  $reason', style: context.text.footnote),
              ),
            if (item.recipe case final recipe?) ...[
              const SizedBox(height: Space.m),
              AppButton(
                label: tr('Zobraziť recept'),
                small: true,
                style: AppButtonStyle.tinted,
                onPressed: () => context.push(Routes.recipe(recipe.id)),
              ),
            ],
            if (item.relatedRecipes.isNotEmpty) ...[
              const SizedBox(height: Space.m),
              Text(tr('Recepty bez tejto vlastnosti'), style: context.text.caption),
              const SizedBox(height: Space.s),
              Wrap(
                spacing: Space.s,
                runSpacing: Space.s,
                children: [
                  for (final r in item.relatedRecipes)
                    AppChip(
                      label: r.title,
                      onTap: () => context.push(Routes.recipe(r.id)),
                    ),
                ],
              ),
            ],
          ],
        ),
      );
}
