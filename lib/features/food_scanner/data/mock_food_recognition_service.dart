import 'dart:io';

import '../domain/food_recognition.dart';

/// Development and test stand-in. It does NOT look at the picture.
///
/// The app never falls back to it: it has to be put into
/// `foodRecognitionServiceProvider` by hand, and every result says
/// [FoodRecognitionResult.isSimulated], which the scanner shows.
class MockFoodRecognitionService implements FoodRecognitionService {
  MockFoodRecognitionService({
    this.predictions = const [
      FoodPrediction(
        foodId: 'goulash',
        label: 'Goulash',
        localizedLabel: 'Guláš',
        confidence: 0.82,
        rank: 1,
      ),
      FoodPrediction(
        foodId: 'gulyasleves',
        label: 'Gulyásleves',
        localizedLabel: 'Gulášová polievka',
        confidence: 0.09,
        rank: 2,
      ),
    ],
    this.certainty = RecognitionCertainty.confident,
    this.error,
  });

  final List<FoodPrediction> predictions;
  final RecognitionCertainty certainty;

  /// Thrown instead of a result.
  final Exception? error;
  bool _ready = false;

  @override
  Future<void> initialize() async => _ready = true;

  @override
  Future<FoodRecognitionResult> recognizeFood(String imagePath) async {
    if (error case final e?) throw e;
    if (!File(imagePath).existsSync()) {
      throw const RecognitionException('Fotografiu sa nepodarilo načítať.');
    }
    return FoodRecognitionResult(
      modelId: 'mock',
      modelVersion: '0',
      imagePath: imagePath,
      predictions: predictions,
      certainty: certainty,
      processingTime: Duration.zero,
      analyzedAt: DateTime.now(),
      isSimulated: true,
    );
  }

  @override
  Future<ModelStatus> getModelStatus() async => ModelStatus(
        availability: _ready ? ModelAvailability.ready : ModelAvailability.notLoaded,
        modelId: 'mock',
        isSimulated: true,
      );

  @override
  Future<void> dispose() async => _ready = false;
}
