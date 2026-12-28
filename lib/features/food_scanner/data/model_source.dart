import 'package:flutter/services.dart';

import '../domain/food_recognition.dart';

/// Unparsed files of a packaged model.
class ModelFiles {
  const ModelFiles({required this.metadata, required this.labels, required this.model});

  final String metadata;
  final String labels;
  final Uint8List model;
}

abstract class ModelSource {
  Future<ModelFiles> load();
}

/// The model that is part of the app. Nothing is ever downloaded.
class AssetModelSource implements ModelSource {
  const AssetModelSource({this.directory = 'assets/ml/food_classifier_v1', this.bundle});

  final String directory;
  final AssetBundle? bundle;

  @override
  Future<ModelFiles> load() async {
    final assets = bundle ?? rootBundle;
    try {
      // Not cached: the bundle would keep 21 MB in memory for good.
      final model = await assets.load('$directory/model.tflite');
      return ModelFiles(
        metadata: await assets.loadString('$directory/metadata.json', cache: false),
        labels: await assets.loadString('$directory/labels.json', cache: false),
        model: Uint8List.sublistView(model),
      );
    } catch (e) {
      throw ModelException('Model rozpoznávania v aplikácii chýba.', cause: e);
    }
  }
}
