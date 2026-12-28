import 'dart:math';
import 'dart:typed_data';

import 'food_recognition.dart';
import 'model_package.dart';

/// Turns the raw model output into ranked dishes.
abstract final class PredictionDecoder {
  static Float64List softmax(List<double> logits) {
    final peak = logits.reduce(max);
    final result = Float64List(logits.length);
    var sum = 0.0;
    for (var i = 0; i < logits.length; i++) {
      sum += result[i] = exp(logits[i] - peak);
    }
    for (var i = 0; i < result.length; i++) {
      result[i] /= sum;
    }
    return result;
  }

  /// Probabilities per class from the bytes of the output tensor.
  static Float64List probabilities(Uint8List bytes, ModelMetadata m) {
    final Float64List values;
    if (m.outputType == 'uint8') {
      values = Float64List(bytes.length);
      for (var i = 0; i < bytes.length; i++) {
        values[i] = (bytes[i] - m.outputZeroPoint) * m.outputScale;
      }
    } else {
      // Copied, because the native buffer may not be aligned.
      values = Float64List.fromList(Uint8List.fromList(bytes).buffer.asFloat32List());
    }
    if (values.length != m.classCount || values.any((v) => !v.isFinite)) {
      throw const ModelException('Model vrátil neočakávaný výsledok.');
    }
    // Applied only to logits: a second softmax would flatten the result.
    return m.outputIsProbability ? values : softmax(values);
  }

  /// Dishes by probability. Classes without a readable name are not part of
  /// any dish, so a hit there lowers the confidence of the others.
  static List<FoodPrediction> top(List<double> probabilities, List<DishLabel> dishes, int count) {
    final scored = [
      for (final d in dishes)
        (dish: d, score: d.classes.fold(0.0, (sum, c) => sum + probabilities[c])),
    ]..sort((a, b) => b.score.compareTo(a.score));
    return [
      for (final (i, s) in scored.take(count).where((s) => s.score > 0).indexed)
        FoodPrediction(
          foodId: s.dish.id,
          label: s.dish.name,
          localizedLabel: s.dish.displayName,
          // Rounding inside a quantised model can add up to slightly over 1.
          confidence: min(1, s.score),
          rank: i + 1,
          typicalFoodKeys: s.dish.foodKeys,
          recipeKey: s.dish.recipeKey,
        ),
    ];
  }

  static RecognitionCertainty certainty(List<FoodPrediction> predictions, ModelMetadata m) {
    final best = predictions.isEmpty ? 0.0 : predictions.first.confidence;
    if (best < m.rejectBelow) return RecognitionCertainty.unrecognized;
    return best < m.uncertainBelow
        ? RecognitionCertainty.uncertain
        : RecognitionCertainty.confident;
  }
}
