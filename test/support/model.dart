import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:reflux_diary/features/food_scanner/data/model_source.dart';
import 'package:reflux_diary/features/food_scanner/domain/model_package.dart';

const modelDirectory = 'assets/ml/food_classifier_v1';

Map<String, Object?> metadataJson() =>
    jsonDecode(File('$modelDirectory/metadata.json').readAsStringSync()) as Map<String, Object?>;

/// Metadata of the shipped model, optionally damaged by the test.
String changedMetadata(void Function(Map<String, Object?>) change) {
  final json = metadataJson();
  change(json);
  return jsonEncode(json);
}

ModelMetadata testMetadata({void Function(Map<String, Object?>)? change}) =>
    ModelMetadata.parse(changedMetadata(change ?? (_) {}));

/// The shipped files, any of which can be replaced.
class FileModelSource implements ModelSource {
  FileModelSource({this.metadata, this.labels, this.model});

  final String? metadata;
  final String? labels;
  final Uint8List? model;
  int loads = 0;

  @override
  Future<ModelFiles> load() async {
    loads++;
    return ModelFiles(
      metadata: metadata ?? File('$modelDirectory/metadata.json').readAsStringSync(),
      labels: labels ?? File('$modelDirectory/labels.json').readAsStringSync(),
      model: model ?? File('$modelDirectory/model.tflite').readAsBytesSync(),
    );
  }
}
