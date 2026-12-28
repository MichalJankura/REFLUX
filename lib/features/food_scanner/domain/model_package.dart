import 'dart:convert';

import 'food_recognition.dart';

/// How the picture is cut before it is scaled to the input size.
enum CropMode { none, center }

/// Contents of `metadata.json`, checked against what this app can run.
class ModelMetadata {
  const ModelMetadata({
    required this.modelId,
    required this.modelVersion,
    required this.modelName,
    required this.license,
    required this.source,
    required this.inputWidth,
    required this.inputHeight,
    required this.inputType,
    required this.outputType,
    required this.outputScale,
    required this.outputZeroPoint,
    required this.outputIsProbability,
    required this.crop,
    required this.cropFraction,
    required this.classCount,
    required this.topK,
    required this.uncertainBelow,
    required this.rejectBelow,
    required this.modelFile,
    required this.labelsFile,
    required this.modelSha256,
    required this.labelsSha256,
    required this.modelBytes,
    required this.selfTest,
  });

  /// Structure of the file this app understands.
  static const supportedSchema = 1;

  final String modelId;
  final String modelVersion;
  final String modelName;
  final String license;
  final String source;
  final int inputWidth;
  final int inputHeight;

  /// `uint8` or `float32`. Both take 0–255 RGB values: models with another
  /// range normalise inside the graph, so it cannot be mixed up here.
  final String inputType;
  final String outputType;
  final double outputScale;
  final int outputZeroPoint;

  /// False means logits, which still need a softmax.
  final bool outputIsProbability;
  final CropMode crop;
  final double cropFraction;
  final int classCount;
  final int topK;
  final double uncertainBelow;
  final double rejectBelow;
  final String modelFile;
  final String labelsFile;
  final String modelSha256;
  final String labelsSha256;
  final int modelBytes;
  final ModelSelfTest selfTest;

  /// Throws [ModelException] for anything the app would misinterpret.
  factory ModelMetadata.parse(String source) {
    try {
      final json = jsonDecode(source) as Map<String, Object?>;
      Never unsupported(String what) =>
          throw ModelException('Model rozpoznávania nie je určený pre túto verziu aplikácie.',
              cause: what);
      T one<T>(String key, Map<String, T> options) =>
          options[json[key]] ?? unsupported('$key: ${json[key]}');

      if (json['schema_version'] != supportedSchema) {
        unsupported('schema_version: ${json['schema_version']}');
      }
      one('task', {'image_classification': true});
      one('input_format', {'RGB': true});
      one('normalization', {'inside_model': true});
      if (json['input_channels'] != 3) unsupported('input_channels');
      final pre = json['preprocessing']! as Map<String, Object?>;
      if (pre['resize'] != 'area_average') unsupported('resize: ${pre['resize']}');
      final crop = CropMode.values.asNameMap()[pre['crop']] ?? unsupported('crop: ${pre['crop']}');
      final thresholds = json['thresholds']! as Map<String, Object?>;
      final quantization = json['output_quantization']! as List;
      final test = json['self_test']! as Map<String, Object?>;
      if (test['pattern'] != 'rgb_v1') unsupported('self_test: ${test['pattern']}');
      return ModelMetadata(
        modelId: json['model_id']! as String,
        modelVersion: json['model_version']! as String,
        modelName: json['model_name']! as String,
        license: json['license']! as String,
        source: json['source']! as String,
        inputWidth: json['input_width']! as int,
        inputHeight: json['input_height']! as int,
        inputType: one('input_dtype', {'uint8': 'uint8', 'float32': 'float32'}),
        outputType: one('output_dtype', {'uint8': 'uint8', 'float32': 'float32'}),
        outputScale: (quantization[0] as num).toDouble(),
        outputZeroPoint: quantization[1] as int,
        outputIsProbability: one('output_activation', {'softmax': true, 'none': false}),
        crop: crop,
        cropFraction: (pre['crop_fraction']! as num).toDouble(),
        classCount: json['class_count']! as int,
        topK: json['top_k']! as int,
        uncertainBelow: (thresholds['uncertain_below']! as num).toDouble(),
        rejectBelow: (thresholds['reject_below']! as num).toDouble(),
        modelFile: json['model_file']! as String,
        labelsFile: json['labels_file']! as String,
        modelSha256: json['model_sha256']! as String,
        labelsSha256: json['labels_sha256']! as String,
        modelBytes: json['model_bytes']! as int,
        selfTest: ModelSelfTest(
          classes: (test['classes']! as List).cast<int>(),
          probabilities: [
            for (final p in test['probabilities']! as List) (p as num).toDouble(),
          ],
          tolerance: (test['tolerance']! as num).toDouble(),
        ),
      );
    } on ModelException {
      rethrow;
    } catch (e) {
      throw ModelException('Popis modelu rozpoznávania je poškodený.', cause: e);
    }
  }
}

/// Expected answer for a generated picture, computed by the plain kernels.
/// An accelerated backend has to match it before the app uses it.
class ModelSelfTest {
  const ModelSelfTest({
    required this.classes,
    required this.probabilities,
    required this.tolerance,
  });

  final List<int> classes;
  final List<double> probabilities;
  final double tolerance;

  bool accepts(List<double> output) => [
        for (final (i, c) in classes.indexed) (output[c] - probabilities[i]).abs() <= tolerance,
      ].every((ok) => ok);
}

/// One dish of the label file. Several model classes may mean the same dish.
class DishLabel {
  const DishLabel({
    required this.id,
    required this.name,
    required this.classes,
    this.localizedName,
    this.foodKeys = const [],
    this.recipeKey,
  });

  final String id;
  final String name;
  final String? localizedName;
  final List<int> classes;

  /// Foods the dish usually contains. A suggestion, not a finding.
  final List<String> foodKeys;

  /// Recipe of the same dish in the app's collection.
  final String? recipeKey;

  String get displayName => localizedName ?? name;

  static List<DishLabel> parseAll(String source, ModelMetadata metadata) {
    try {
      final json = jsonDecode(source) as Map<String, Object?>;
      if (json['format'] != 1 || json['model_id'] != metadata.modelId) {
        throw const ModelException('Zoznam jedál nepatrí k modelu rozpoznávania.');
      }
      final dishes = [
        for (final d in (json['dishes']! as List).cast<Map<String, Object?>>())
          DishLabel(
            id: d['id']! as String,
            name: d['name_en']! as String,
            localizedName: d['name_sk'] as String?,
            classes: (d['classes']! as List).cast<int>(),
            foodKeys: (d['foods']! as List).cast<String>(),
            recipeKey: d['recipe'] as String?,
          ),
      ];
      final outOfRange = dishes.any(
        (d) => d.classes.isEmpty || d.classes.any((c) => c < 0 || c >= metadata.classCount),
      );
      if (dishes.isEmpty || outOfRange) {
        throw const ModelException('Zoznam jedál nepatrí k modelu rozpoznávania.');
      }
      return dishes;
    } on ModelException {
      rethrow;
    } catch (e) {
      throw ModelException('Zoznam jedál modelu je poškodený.', cause: e);
    }
  }
}
