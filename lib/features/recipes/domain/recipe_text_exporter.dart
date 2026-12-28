import '../../../core/utils/formatters.dart';
import '../../../shared/models/nutrition.dart';
import 'recipe.dart';

/// Plain-text version of a recipe for sharing outside the app.
/// The private note and rating are left out on purpose.
String recipeToText(Recipe recipe) {
  final nutrition = recipe.nutritionPerServing;
  final b = StringBuffer()..writeln(recipe.title.toUpperCase());
  if (recipe.description.isNotEmpty) b.writeln(recipe.description);
  b
    ..writeln()
    ..writeln('Porcie: ${recipe.servings}');
  if (recipe.preparationMinutes != null) b.writeln('Čas: ${recipe.preparationMinutes} min');
  b
    ..writeln()
    ..writeln('INGREDIENCIE');
  for (final i in recipe.ingredients) {
    final amount = i.amount == null ? '' : '${Fmt.number(i.amount)} ${i.unit.label} ';
    b.writeln('• $amount${i.name}');
  }
  b
    ..writeln()
    ..writeln('POSTUP');
  for (final (index, step) in recipe.steps.indexed) {
    b.writeln('${index + 1}. $step');
  }
  b
    ..writeln()
    ..writeln('NUTRIČNÉ HODNOTY NA PORCIU (orientačné)');
  for (final n in Nutrient.values) {
    final value = nutrition[n];
    if (value == null) continue;
    final prefix = nutrition.isPartial(n) ? 'min. ' : '';
    b.writeln('${n.label}: $prefix${Fmt.number(value, decimals: n.decimals)} ${n.unit}');
  }
  b
    ..writeln()
    ..writeln('Exportované z aplikácie Reflux Diary');
  return b.toString();
}
