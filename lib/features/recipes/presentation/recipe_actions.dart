import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/ids.dart';
import '../../../core/utils/text_search.dart';
import '../../../core/widgets/widgets.dart';
import '../../food_diary/domain/meal_factory.dart';
import '../../meal_planner/presentation/planned_meal_editor.dart';
import '../domain/recipe.dart';
import '../domain/recipe_text_exporter.dart';

abstract final class RecipeActions {
  static Future<bool> saveUserData(WidgetRef ref, Recipe recipe, RecipeUserData data) =>
      runWithFeedback(
        () => ref.read(recipeRepositoryProvider).saveUserData(recipe.id, data),
      );

  static Future<bool> toggleFavourite(WidgetRef ref, Recipe recipe) => saveUserData(
        ref,
        recipe,
        recipe.userData.copyWith(isFavorite: !recipe.userData.isFavorite),
      );

  static void addToDiary(BuildContext context, Recipe recipe, {double servings = 1}) =>
      context.push(
        Routes.mealEdit,
        extra: MealFactory.fromRecipe(recipe, servings: servings),
      );

  static Future<void> addToPlan(BuildContext context, Recipe recipe, {double servings = 1}) =>
      showPlannedMealEditor(context, recipe: recipe, servings: servings);

  /// Creates an editable copy and opens it.
  static Future<void> copyToOwn(BuildContext context, WidgetRef ref, Recipe recipe) async {
    final now = DateTime.now();
    final copy = recipe.copyWith(
      id: newId(),
      title: tr('{t} (kópia)', {'t': recipe.title}),
      ingredients: MealFactory.withNewIds(recipe.ingredients),
      author: '',
      isCustom: true,
      userData: const RecipeUserData(),
      createdAt: now,
      updatedAt: now,
    );
    final ok = await runWithFeedback(
      () => ref.read(recipeRepositoryProvider).saveRecipe(copy),
      success: tr('Kópia je medzi vlastnými receptami.'),
    );
    if (ok && context.mounted) context.push(Routes.recipeEdit, extra: copy);
  }

  static Future<void> export(WidgetRef ref, Recipe recipe) => runWithFeedback(() async {
        final name = normalizeText(recipe.title).replaceAll(RegExp('[^a-z0-9]+'), '-');
        final saved = await ref.read(fileExchangeProvider).save(
              name: 'recept-$name.txt',
              bytes: utf8.encode('\uFEFF${recipeToText(recipe)}'),
              mimeType: 'text/plain',
            );
        if (saved) showAppMessage(tr('Recept je uložený do súboru.'));
      });

  static Future<bool> delete(BuildContext context, WidgetRef ref, Recipe recipe) async {
    final yes = await confirmDialog(
      context,
      title: tr('Odstrániť recept?'),
      message: tr('„{t}“ sa odstráni z tvojich receptov. Zapísané jedlá zostanú.',
          {'t': recipe.title}),
      confirmLabel: tr('Odstrániť'),
      destructive: true,
    );
    if (!yes) return false;
    final repository = ref.read(recipeRepositoryProvider);
    return runWithFeedback(
      () => repository.deleteRecipe(recipe.id),
      success: tr('Recept bol odstránený.'),
      undoLabel: tr('Vrátiť'),
      onUndo: () => repository.saveRecipe(recipe),
    );
  }

  static List<MenuAction> menu(BuildContext context, WidgetRef ref, Recipe recipe) => [
        MenuAction(
          tr('Zapísať do denníka'),
          Icons.menu_book_rounded,
          () => addToDiary(context, recipe),
        ),
        MenuAction(
          tr('Pridať do jedálnička'),
          Icons.calendar_month_rounded,
          () => addToPlan(context, recipe),
        ),
        MenuAction(
          tr('Skopírovať medzi vlastné'),
          Icons.copy_rounded,
          () => copyToOwn(context, ref, recipe),
        ),
        MenuAction(
          tr('Exportovať do súboru'),
          Icons.ios_share_rounded,
          () => export(ref, recipe),
        ),
        if (recipe.isCustom) ...[
          MenuAction(
            tr('Upraviť'),
            Icons.edit_rounded,
            () => context.push(Routes.recipeEdit, extra: recipe),
          ),
          MenuAction(
            tr('Odstrániť'),
            Icons.delete_outline_rounded,
            () => delete(context, ref, recipe),
            destructive: true,
          ),
        ],
      ];
}
