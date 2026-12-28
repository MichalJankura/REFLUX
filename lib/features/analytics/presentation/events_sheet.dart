import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../food_diary/domain/meal.dart';
import '../../food_diary/presentation/meal_tile.dart';
import '../../symptoms/domain/symptom.dart';
import '../../symptoms/presentation/symptom_tile.dart';
import '../domain/analytics_models.dart';

/// Records behind a point of a chart.
Future<void> showEvents(
  BuildContext context, {
  required String title,
  String? explanation,
  List<SymptomEntry> symptoms = const [],
  List<Meal> meals = const [],
  List<Meal> allMeals = const [],
  List<MealSymptomLink> links = const [],
}) {
  if (symptoms.isEmpty && meals.isEmpty && allMeals.isEmpty && links.isEmpty && explanation == null) {
    return Future.value();
  }
  const row = EdgeInsets.symmetric(vertical: 8);
  return showAppSheet<void>(
    context,
    maxWidth: 620,
    (_) => AppBottomSheet(
      title: title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (explanation != null) ...[
            Text(explanation, style: context.text.callout),
            const SizedBox(height: Space.l),
          ],
          for (final s in symptoms) SymptomTile(s, showDate: true, padding: row),
          for (final l in links)
            SymptomTile(l.symptom, showDate: true, padding: row, detail: linkText(l)),
          if (meals.isNotEmpty) ...[
            FieldLabel(tr('Jedlá, po ktorých nasledovali ťažkosti')),
            for (final m in meals.reversed) MealTile(m, showDate: true),
          ],
          for (final m in allMeals) MealTile(m, showDate: true),
        ],
      ),
    ),
  );
}

String linkText(MealSymptomLink l) =>
    tr('{d} po jedle {m}', {'d': Fmt.duration(l.delay), 'm': l.meal.name});
