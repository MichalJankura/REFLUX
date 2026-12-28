import '../../../core/errors/app_exception.dart';

/// Recognises which dish is on a photo, entirely on this device.
///
/// It names a dish. It does not see ingredients, weight or nutrition.
abstract class FoodRecognitionService {
  /// Loads and checks the model. Safe to call repeatedly.
  Future<void> initialize();

  Future<FoodRecognitionResult> recognizeFood(String imagePath);

  Future<ModelStatus> getModelStatus();

  /// Frees native memory. The next call loads the model again.
  Future<void> dispose();
}

/// How far the best prediction can be trusted. The limits come with the model.
enum RecognitionCertainty {
  confident,

  /// Worth offering, but the user has to choose.
  uncertain,

  /// Probably a dish the model does not know, or no food at all.
  unrecognized,
}

class FoodPrediction {
  const FoodPrediction({
    required this.foodId,
    required this.label,
    required this.localizedLabel,
    required this.confidence,
    required this.rank,
    this.typicalFoodKeys = const [],
    this.recipeKey,
  });

  /// Stable identifier of the dish in the model's label file.
  final String foodId;

  /// Name used by the model, usually English or original.
  final String label;

  /// Slovak name, or [label] when there is none.
  final String localizedLabel;

  /// 0–1. The model's own estimate, not a measured accuracy.
  final double confidence;

  /// 1 is the best match.
  final int rank;

  /// Foods the dish usually contains, from the app's own catalogue. The model
  /// did not see them.
  final List<String> typicalFoodKeys;

  /// The app's recipe for the same dish.
  final String? recipeKey;

  Map<String, Object?> toJson() => {
        'foodId': foodId,
        'label': label,
        'localizedLabel': localizedLabel,
        'confidence': confidence,
        'rank': rank,
        'typicalFoodKeys': typicalFoodKeys,
        'recipeKey': recipeKey,
      };

  factory FoodPrediction.fromJson(Map<String, Object?> json) => FoodPrediction(
        foodId: json['foodId']! as String,
        label: json['label']! as String,
        localizedLabel: json['localizedLabel']! as String,
        confidence: (json['confidence']! as num).toDouble(),
        rank: json['rank']! as int,
        typicalFoodKeys: ((json['typicalFoodKeys'] as List?) ?? const []).cast(),
        recipeKey: json['recipeKey'] as String?,
      );
}

/// Time spent in the parts of one recognition.
class RecognitionTimings {
  const RecognitionTimings({
    this.decoding = Duration.zero,
    this.preprocessing = Duration.zero,
    this.inference = Duration.zero,
  });

  final Duration decoding;
  final Duration preprocessing;
  final Duration inference;
}

class FoodRecognitionResult {
  const FoodRecognitionResult({
    required this.modelId,
    required this.modelVersion,
    required this.imagePath,
    required this.predictions,
    required this.certainty,
    required this.processingTime,
    required this.analyzedAt,
    this.timings = const RecognitionTimings(),
    this.isSimulated = false,
  });

  final String modelId;
  final String modelVersion;
  final String imagePath;

  /// Best match first.
  final List<FoodPrediction> predictions;
  final RecognitionCertainty certainty;
  final Duration processingTime;
  final DateTime analyzedAt;
  final RecognitionTimings timings;

  /// True only for the development stand-in. The UI must say so.
  final bool isSimulated;

  bool get isUncertain => certainty != RecognitionCertainty.confident;
}

enum ModelAvailability { notLoaded, loading, ready, failed }

/// Which code computes the model.
enum InferenceBackend {
  xnnpack('XNNPACK (procesor)'),
  cpu('Základný výpočet (procesor)');

  const InferenceBackend(this.label);

  final String label;
}

class ModelStatus {
  const ModelStatus({
    required this.availability,
    this.modelId,
    this.modelName,
    this.modelVersion,
    this.license,
    this.dishCount,
    this.modelBytes,
    this.backend,
    this.initializationTime,
    this.error,
    this.isSimulated = false,
  });

  final ModelAvailability availability;
  final String? modelId;
  final String? modelName;
  final String? modelVersion;
  final String? license;
  final int? dishCount;
  final int? modelBytes;
  final InferenceBackend? backend;
  final Duration? initializationTime;

  /// Set when [availability] is [ModelAvailability.failed].
  final AppException? error;
  final bool isSimulated;
}

/// The model is missing, damaged or does not fit this version of the app.
class ModelException extends AppException {
  const ModelException(super.message, {super.cause});
}

/// The picture could not be read or analysed.
class RecognitionException extends AppException {
  const RecognitionException(super.message, {super.cause});
}
