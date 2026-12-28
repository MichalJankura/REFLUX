import 'food_recognition.dart';

// Contracts for later versions. There is deliberately no implementation: a
// photo alone does not give reliable ingredients or weight, and the app must
// not look as if it did.

/// Finds the parts of a plate. Needs a verified model with a clear licence.
abstract class FoodSegmentationService {
  Future<FoodSegmentationResult> segmentFood(String imagePath);
}

class FoodSegment {
  const FoodSegment({required this.foodId, required this.confidence, required this.areaShare});

  final String foodId;
  final double confidence;

  /// Share of the picture, 0–1.
  final double areaShare;
}

class FoodSegmentationResult {
  const FoodSegmentationResult({required this.modelId, required this.segments});

  final String modelId;
  final List<FoodSegment> segments;
}

/// Guesses the size of a portion. The user would still have to confirm it.
abstract class PortionEstimationService {
  Future<PortionEstimationResult> estimatePortion(
    String imagePath,
    FoodRecognitionResult recognition,
  );
}

class PortionEstimationResult {
  const PortionEstimationResult({required this.minimumGrams, required this.maximumGrams});

  /// Always a range, never a single number.
  final double minimumGrams;
  final double maximumGrams;
}
