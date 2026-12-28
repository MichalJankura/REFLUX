import '../../../shared/models/food_enums.dart';

/// Recognises food in a photo.
///
/// Implementations may be an on-device model or a remote endpoint; the UI only
/// depends on this contract and on [FoodAnalysisResult.isSimulated].
abstract class FoodImageAnalyzer {
  Future<FoodAnalysisResult> analyze(String imagePath);
}

class DetectedIngredient {
  const DetectedIngredient({
    required this.name,
    required this.confidence,
    this.estimatedAmount,
    this.unit = MeasureUnit.gram,
  });

  final String name;

  /// 0–1.
  final double confidence;

  /// Rough guess to be corrected by the user; null when not estimated.
  final double? estimatedAmount;
  final MeasureUnit unit;
}

class DishCandidate {
  const DishCandidate({
    required this.name,
    required this.confidence,
    required this.ingredients,
    this.preparation,
  });

  final String name;
  final double confidence;
  final List<DetectedIngredient> ingredients;
  final PreparationMethod? preparation;
}

class FoodAnalysisResult {
  const FoodAnalysisResult({
    required this.candidates,
    required this.isSimulated,
    required this.analyzerName,
  });

  /// Best match first.
  final List<DishCandidate> candidates;

  /// True when no real recognition took place. The UI must say so.
  final bool isSimulated;
  final String analyzerName;
}
