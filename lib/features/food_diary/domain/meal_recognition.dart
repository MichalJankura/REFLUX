import 'dart:convert';

/// What the on-device model said about the photo of a meal. Kept so it stays
/// clear which part of the entry came from the model.
class MealRecognition {
  const MealRecognition({
    required this.modelId,
    required this.modelVersion,
    required this.analyzedAt,
    required this.candidates,
    this.confirmedFoodId,
    this.wasUncertain = false,
  });

  final String modelId;
  final String modelVersion;
  final DateTime analyzedAt;

  /// Best match first.
  final List<RecognizedDish> candidates;

  /// Dish the user picked. Null when they typed a name of their own.
  final String? confirmedFoodId;
  final bool wasUncertain;

  RecognizedDish? get confirmed =>
      candidates.where((c) => c.foodId == confirmedFoodId).firstOrNull;

  String encode() => jsonEncode({
        'modelId': modelId,
        'modelVersion': modelVersion,
        'analyzedAt': analyzedAt.toUtc().toIso8601String(),
        'confirmedFoodId': confirmedFoodId,
        'wasUncertain': wasUncertain,
        'candidates': [
          for (final c in candidates)
            {'foodId': c.foodId, 'name': c.name, 'confidence': c.confidence},
        ],
      });

  /// Null for missing or unreadable data: a meal stays usable without it.
  static MealRecognition? decode(String? source) {
    if (source == null) return null;
    try {
      final json = jsonDecode(source) as Map<String, Object?>;
      return MealRecognition(
        modelId: json['modelId']! as String,
        modelVersion: json['modelVersion']! as String,
        analyzedAt: DateTime.parse(json['analyzedAt']! as String).toLocal(),
        confirmedFoodId: json['confirmedFoodId'] as String?,
        wasUncertain: json['wasUncertain'] == true,
        candidates: [
          for (final c in (json['candidates']! as List).cast<Map<String, Object?>>())
            RecognizedDish(
              foodId: c['foodId']! as String,
              name: c['name']! as String,
              confidence: (c['confidence']! as num).toDouble(),
            ),
        ],
      );
    } catch (_) {
      return null;
    }
  }
}

class RecognizedDish {
  const RecognizedDish({required this.foodId, required this.name, required this.confidence});

  final String foodId;
  final String name;
  final double confidence;
}
