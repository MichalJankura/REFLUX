import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/ingredient.dart';
import '../domain/personal_observations.dart';

/// The user's own records related to a meal, worded as co-occurrence.
class PersonalObservationsPanel extends ConsumerWidget {
  const PersonalObservationsPanel({
    required this.ingredients,
    this.dishName = '',
    super.key,
  });

  final List<Ingredient> ingredients;
  final String dishName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hours = ref.watch(settingsProvider.select((s) => s.value?.symptomWindowHours ?? 4));
    return AppSection(
      title: tr('Tvoje doterajšie záznamy'),
      child: AsyncView(
        value: ref.watch(analyticsEngineProvider),
        builder: (engine) {
          final found = PersonalObservations.find(engine, ingredients, dishName: dishName);
          if (found.isEmpty) {
            return Text(
              tr('K tomuto jedlu zatiaľ nemáš dosť záznamov na osobné porovnanie.'),
              style: context.text.callout,
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final a in found.take(PersonalObservations.maximumShown))
                Padding(
                  padding: const EdgeInsets.only(bottom: Space.m),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              a.factor.label,
                              style: context.text.callout.copyWith(fontWeight: FontWeight.w500),
                            ),
                          ),
                          const SizedBox(width: Space.s),
                          AppBadge(a.evidence.label),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        tr(
                          'Do {h} hodín si zapísala ťažkosti po {a} z {b} takýchto jedál, '
                          'po ostatných jedlách v {c} z {d} prípadov.',
                          {
                            'h': hours,
                            'a': a.withFactorFollowed,
                            'b': a.withFactor,
                            'c': a.othersFollowed,
                            'd': a.others,
                          },
                        ),
                        style: context.text.footnote,
                      ),
                    ],
                  ),
                ),
              Text(
                tr('Ide o spoločný výskyt v denníku. Neznamená, že jedlo ťažkosti spôsobilo.'),
                style: context.text.footnote,
              ),
            ],
          );
        },
      ),
    );
  }
}
