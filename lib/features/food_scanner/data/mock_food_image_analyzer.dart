import 'dart:io';

import 'package:crypto/crypto.dart';

import '../../../core/errors/app_exception.dart';
import '../../../shared/models/food_enums.dart';
import '../domain/food_image_analyzer.dart';

/// Demo stand-in: does NOT look at the picture.
///
/// It picks one of the scripted scenarios from a hash of the file, so the same
/// photo always gives the same simulated result.
class MockFoodImageAnalyzer implements FoodImageAnalyzer {
  const MockFoodImageAnalyzer({this.delay = const Duration(milliseconds: 1400)});

  final Duration delay;

  @override
  Future<FoodAnalysisResult> analyze(String imagePath) async {
    final file = File(imagePath);
    if (!file.existsSync()) {
      throw const AppException('Fotografiu sa nepodarilo načítať.');
    }
    final hash = md5.convert(await file.readAsBytes()).bytes;
    await Future<void>.delayed(delay);
    final first = hash.first % scenarios.length;
    return FoodAnalysisResult(
      isSimulated: true,
      analyzerName: 'Ukážkový analyzátor',
      candidates: [
        for (var i = 0; i < 3; i++) scenarios[(first + i) % scenarios.length],
      ],
    );
  }

  static const scenarios = [
    DishCandidate(
      name: 'Kuracie prsia s ryžou a mrkvou',
      confidence: 0.86,
      preparation: PreparationMethod.stewed,
      ingredients: [
        DetectedIngredient(name: 'Kuracie prsia', confidence: 0.92, estimatedAmount: 150),
        DetectedIngredient(name: 'Ryža biela (suchá)', confidence: 0.88, estimatedAmount: 70),
        DetectedIngredient(name: 'Mrkva', confidence: 0.81, estimatedAmount: 80),
        DetectedIngredient(name: 'Olivový olej', confidence: 0.42, estimatedAmount: 5, unit: MeasureUnit.milliliter),
      ],
    ),
    DishCandidate(
      name: 'Špagety s paradajkovou omáčkou',
      confidence: 0.79,
      preparation: PreparationMethod.boiled,
      ingredients: [
        DetectedIngredient(name: 'Cestoviny (suché)', confidence: 0.94, estimatedAmount: 100),
        DetectedIngredient(name: 'Paradajky krájané v konzerve', confidence: 0.83, estimatedAmount: 150),
        DetectedIngredient(name: 'Cesnak', confidence: 0.38, estimatedAmount: 4),
        DetectedIngredient(name: 'Parmezán', confidence: 0.74, estimatedAmount: 15),
      ],
    ),
    DishCandidate(
      name: 'Pizza so syrom a salámou',
      confidence: 0.9,
      preparation: PreparationMethod.baked,
      ingredients: [
        DetectedIngredient(name: 'Pizza mrazená salámová', confidence: 0.77, estimatedAmount: 300),
      ],
    ),
    DishCandidate(
      name: 'Zeleninový šalát s dresingom',
      confidence: 0.72,
      preparation: PreparationMethod.raw,
      ingredients: [
        DetectedIngredient(name: 'Šalát hlávkový', confidence: 0.9, estimatedAmount: 80),
        DetectedIngredient(name: 'Paradajka', confidence: 0.87, estimatedAmount: 100),
        DetectedIngredient(name: 'Uhorka šalátová', confidence: 0.84, estimatedAmount: 80),
        // Deliberately not in the database: shows how unknown data is handled.
        DetectedIngredient(name: 'Neznámy dresing', confidence: 0.35),
      ],
    ),
    DishCandidate(
      name: 'Ovsená kaša s banánom',
      confidence: 0.83,
      preparation: PreparationMethod.boiled,
      ingredients: [
        DetectedIngredient(name: 'Ovsené vločky', confidence: 0.86, estimatedAmount: 60),
        DetectedIngredient(name: 'Banán', confidence: 0.93, estimatedAmount: 1, unit: MeasureUnit.piece),
        DetectedIngredient(name: 'Mlieko polotučné 1,5 %', confidence: 0.55, estimatedAmount: 200, unit: MeasureUnit.milliliter),
      ],
    ),
    DishCandidate(
      name: 'Vyprážaný rezeň s hranolkami',
      confidence: 0.81,
      preparation: PreparationMethod.fried,
      ingredients: [
        DetectedIngredient(name: 'Bravčové karé', confidence: 0.71, estimatedAmount: 150),
        DetectedIngredient(name: 'Hranolky vyprážané', confidence: 0.95, estimatedAmount: 180),
        DetectedIngredient(name: 'Repkový olej', confidence: 0.4, estimatedAmount: 15, unit: MeasureUnit.milliliter),
        DetectedIngredient(name: 'Tatárska omáčka', confidence: 0.58, estimatedAmount: 40),
      ],
    ),
    DishCandidate(
      name: 'Pečený losos s brokolicou',
      confidence: 0.88,
      preparation: PreparationMethod.baked,
      ingredients: [
        DetectedIngredient(name: 'Losos', confidence: 0.95, estimatedAmount: 150),
        DetectedIngredient(name: 'Brokolica', confidence: 0.93, estimatedAmount: 150),
        DetectedIngredient(name: 'Zemiaky', confidence: 0.61, estimatedAmount: 200),
      ],
    ),
  ];
}
