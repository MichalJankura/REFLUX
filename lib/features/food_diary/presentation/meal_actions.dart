import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/widgets/widgets.dart';
import '../../symptoms/presentation/symptom_editor.dart';
import '../domain/meal.dart';
import '../domain/meal_factory.dart';

/// Actions on a diary entry, shared by lists, detail and context menus.
abstract final class MealActions {
  static void edit(BuildContext context, Meal meal) =>
      context.push(Routes.mealEdit, extra: meal);

  static void repeat(BuildContext context, Meal meal) =>
      context.push(Routes.mealEdit, extra: MealFactory.repeat(meal));

  static Future<bool> delete(WidgetRef ref, Meal meal) {
    final repository = ref.read(mealRepositoryProvider);
    return runWithFeedback(
      () => repository.deleteMeal(meal.id),
      success: tr('Jedlo bolo odstránené.'),
      undoLabel: tr('Vrátiť'),
      onUndo: () => repository.saveMeal(meal),
    );
  }

  static List<MenuAction> menu(BuildContext context, WidgetRef ref, Meal meal) => [
        MenuAction(tr('Upraviť'), Icons.edit_rounded, () => edit(context, meal)),
        MenuAction(tr('Zopakovať'), Icons.replay_rounded, () => repeat(context, meal)),
        MenuAction(
          tr('Zaznamenať symptóm po jedle'),
          Icons.favorite_rounded,
          () => showSymptomEditor(context, lastMealAt: meal.consumedAt),
        ),
        MenuAction(
          tr('Odstrániť'),
          Icons.delete_outline_rounded,
          () => delete(ref, meal),
          destructive: true,
        ),
      ];
}
