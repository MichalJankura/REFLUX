import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_providers.dart';
import '../../../app/navigation.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/l10n/tr.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/widgets.dart';
import '../../../shared/models/ingredient.dart';
import '../../../shared/widgets/ingredient_list_editor.dart';
import '../../../shared/widgets/nutrition_panel.dart';
import '../../../shared/widgets/photo.dart';
import '../../food_diary/domain/meal.dart';
import '../../food_diary/domain/meal_factory.dart';
import '../../food_intelligence/presentation/assessment_panel.dart';
import '../domain/food_image_analyzer.dart';
import '../domain/ingredient_matcher.dart';

sealed class _Step {
  const _Step();
}

class _Idle extends _Step {
  const _Idle();
}

class _Analyzing extends _Step {
  const _Analyzing(this.photo);
  final String photo;
}

class _Failed extends _Step {
  const _Failed(this.photo, this.error);
  final String photo;
  final Object error;
}

class _Review extends _Step {
  const _Review(this.photo, this.result, this.candidate, this.ingredients);
  final String photo;
  final FoodAnalysisResult result;
  final DishCandidate candidate;
  final List<Ingredient> ingredients;
}

class ScannerScreen extends ConsumerStatefulWidget {
  const ScannerScreen({super.key});

  @override
  ConsumerState<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends ConsumerState<ScannerScreen> {
  _Step _step = const _Idle();
  final _name = TextEditingController();
  bool _saving = false;
  bool _choosing = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    setState(() => _choosing = true);
    final photo = await choosePhoto(context, ref);
    if (!mounted) return;
    setState(() => _choosing = false);
    if (photo != null) await _analyze(photo);
  }

  Future<void> _analyze(String photo) async {
    setState(() => _step = _Analyzing(photo));
    try {
      final file = ref.read(photoStorageProvider).resolve(photo);
      if (file == null) throw const StorageException('Fotografia sa nenašla.');
      final result = await ref.read(foodImageAnalyzerProvider).analyze(file.path);
      if (!mounted) return;
      // A cancelled or replaced analysis must not overwrite the current step.
      if (_step case _Analyzing(photo: final current) when current == photo) {
        if (result.candidates.isEmpty) {
          throw const AppException('Na fotografii sa nepodarilo rozpoznať jedlo.');
        }
        _choose(photo, result, result.candidates.first);
      }
    } catch (e) {
      if (mounted) setState(() => _step = _Failed(photo, e));
    }
  }

  void _choose(String photo, FoodAnalysisResult result, DishCandidate candidate) {
    final foods = ref.read(foodsProvider).value ?? const [];
    _name.text = candidate.name;
    setState(() => _step = _Review(photo, result, candidate, [
          for (final d in candidate.ingredients) IngredientMatcher.toIngredient(d, foods),
        ]));
  }

  Future<void> _discard(String photo) async {
    setState(() => _step = const _Idle());
    await ref.read(photoStorageProvider).delete(photo);
  }

  Meal _meal(_Review r) => MealFactory.blank().copyWith(
        name: _name.text.trim().isEmpty ? r.candidate.name : _name.text.trim(),
        ingredients: r.ingredients,
        photoPath: () => r.photo,
        preparationMethod: () => r.candidate.preparation,
        source: MealSource.scanner,
      );

  Future<void> _save(_Review r) async {
    setState(() => _saving = true);
    final meal = _meal(r);
    final ok = await runWithFeedback(
      () => ref.read(mealRepositoryProvider).saveMeal(meal),
      success: tr('Jedlo je zapísané v denníku.'),
    );
    if (!mounted) return;
    setState(() {
      _saving = false;
      if (ok) _step = const _Idle();
    });
    if (ok) context.push(Routes.meal(meal.id));
  }

  Future<void> _openEditor(_Review r) async {
    final meal = _meal(r);
    await context.push(Routes.mealEdit, extra: meal);
    if (!mounted) return;
    // Saved there: do not offer to save the same photo again.
    if (await ref.read(mealRepositoryProvider).getMealById(meal.id) != null && mounted) {
      setState(() => _step = const _Idle());
    }
  }

  @override
  Widget build(BuildContext context) {
    final step = _step;
    return AppPage(
      title: tr('Skener jedla'),
      children: switch (step) {
        _Idle() => [_intro()],
        _Analyzing(:final photo) => [_analyzing(photo)],
        _Failed(:final photo, :final error) => [
            AppErrorState(error: error, onRetry: () => _analyze(photo)),
            Center(
              child: AppButton(
                label: tr('Vybrať inú fotografiu'),
                style: AppButtonStyle.plain,
                onPressed: () => _discard(photo),
              ),
            ),
          ],
        _Review() => _review(step),
      },
    );
  }

  Widget _intro() => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: AppCard(
            padding: const EdgeInsets.all(Space.xxl),
            child: Column(
              children: [
                const IconTile(Icons.center_focus_strong_rounded, size: 76),
                const SizedBox(height: Space.xl),
                Text(
                  tr('Odfoť jedlo a uprav návrh'),
                  style: context.text.title2,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: Space.s),
                Text(
                  tr('Navrhne sa názov a ingrediencie. Všetko môžeš pred uložením opraviť.'),
                  style: context.text.subhead,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: Space.xl),
                AppButton(
                  label: tr('Vybrať fotografiu'),
                  icon: Icons.add_a_photo_rounded,
                  isLoading: _choosing,
                  onPressed: _start,
                ),
                const SizedBox(height: Space.xl),
                const _SimulationNotice(),
              ],
            ),
          ),
        ),
      );

  Widget _analyzing(String photo) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: AppCard(
            child: Column(
              children: [
                AppPhoto(name: photo, height: 280, width: double.infinity),
                AppLoadingState(message: tr('Pripravuje sa ukážkový návrh')),
                AppButton(
                  label: tr('Zrušiť'),
                  style: AppButtonStyle.secondary,
                  small: true,
                  onPressed: () => _discard(photo),
                ),
              ],
            ),
          ),
        ),
      );

  List<Widget> _review(_Review r) {
    final unmatched = r.ingredients.where((i) => i.foodId == null).length;
    return [
      if (r.result.isSimulated) const _SimulationNotice(),
      TwoPane(
        main: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppPhoto(name: r.photo, height: 240, width: double.infinity),
                const SizedBox(height: Space.l),
                FieldLabel(tr('Čo je na fotografii?')),
                Wrap(
                  spacing: Space.s,
                  runSpacing: Space.s,
                  children: [
                    for (final c in r.result.candidates)
                      AppChip(
                        label: '${c.name} · ${Fmt.percent(c.confidence)}',
                        selected: identical(c, r.candidate),
                        onTap: () => _choose(r.photo, r.result, c),
                      ),
                  ],
                ),
                const SizedBox(height: Space.l),
                AppTextField(controller: _name, label: tr('Názov jedla'), maxLength: 120),
              ],
            ),
          ),
          AppSection(
            title: tr('Navrhnuté ingrediencie'),
            subtitle: unmatched == 0
                ? tr('Množstvá sú len odhad, uprav ich podľa skutočnosti.')
                : tr('Bez zhody v databáze: {n}. Nahraď ich potravinou, aby sa započítali.',
                    {'n': unmatched}),
            child: IngredientListEditor(
              ingredients: r.ingredients,
              onChanged: (items) =>
                  setState(() => _step = _Review(r.photo, r.result, r.candidate, items)),
            ),
          ),
        ],
        side: [
          AppSection(
            title: tr('Nutričné hodnoty'),
            child: NutritionTable(r.ingredients.nutrition),
          ),
          AssessmentPanel(ingredients: r.ingredients, preparation: r.candidate.preparation),
        ],
      ),
      Wrap(
        spacing: Space.m,
        runSpacing: Space.m,
        children: [
          AppButton(
            label: tr('Uložiť do denníka'),
            icon: Icons.check_rounded,
            isLoading: _saving,
            onPressed: () => _save(r),
          ),
          AppButton(
            label: tr('Doplniť podrobnosti'),
            style: AppButtonStyle.secondary,
            onPressed: () => _openEditor(r),
          ),
          AppButton(
            label: tr('Zahodiť'),
            style: AppButtonStyle.plain,
            onPressed: () => _discard(r.photo),
          ),
        ],
      ),
    ];
  }
}

class _SimulationNotice extends StatelessWidget {
  const _SimulationNotice();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      padding: const EdgeInsets.all(Space.l),
      decoration: BoxDecoration(
        color: c.tint(c.warning),
        borderRadius: BorderRadius.circular(Radii.m),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.science_rounded, size: 20, color: c.warning),
          const SizedBox(width: Space.m),
          Expanded(
            child: Text(
              tr('Simulované rozpoznávanie. Táto verzia fotografiu neanalyzuje, návrh je '
                  'ukážkový a nemusí zodpovedať tvojmu jedlu.'),
              style: context.text.callout,
            ),
          ),
        ],
      ),
    );
  }
}
