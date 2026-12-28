import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:reflux_diary/features/food_scanner/domain/food_recognition.dart';
import 'package:reflux_diary/features/food_scanner/domain/model_package.dart';
import 'package:reflux_diary/features/food_scanner/domain/prediction_decoder.dart';

import '../support/model.dart';

void main() {
  group('metadata', () {
    test('of the shipped model describes the shipped files', () {
      final m = testMetadata();
      final model = File('$modelDirectory/${m.modelFile}').readAsBytesSync();
      final labels = File('$modelDirectory/${m.labelsFile}').readAsBytesSync();
      expect(sha256.convert(model).toString(), m.modelSha256);
      expect(sha256.convert(labels).toString(), m.labelsSha256);
      expect(model.length, m.modelBytes);
      expect((m.inputWidth, m.inputHeight, m.classCount), (192, 192, 2024));
      expect(m.license, 'Apache-2.0');
      expect(m.rejectBelow, lessThan(m.uncertainBelow));
      expect(File('$modelDirectory/LICENSE.txt').readAsStringSync(), contains('Apache License'));
    });

    test('anything the app does not understand is refused', () {
      final cases = <String, void Function(Map<String, Object?>)>{
        'newer schema': (m) => m['schema_version'] = 2,
        'other task': (m) => m['task'] = 'image_segmentation',
        'BGR': (m) => m['input_format'] = 'BGR',
        'grey': (m) => m['input_channels'] = 1,
        'other normalisation': (m) => m['normalization'] = 'imagenet',
        'other resize': (m) => (m['preprocessing']! as Map)['resize'] = 'nearest',
        'other crop': (m) => (m['preprocessing']! as Map)['crop'] = 'smart',
        'int8 input': (m) => m['input_dtype'] = 'int8',
        'unknown activation': (m) => m['output_activation'] = 'sigmoid',
        'missing field': (m) => m.remove('class_count'),
        'wrong type': (m) => m['input_width'] = '192',
      };
      for (final MapEntry(:key, :value) in cases.entries) {
        expect(
          () => testMetadata(change: value),
          throwsA(isA<ModelException>()),
          reason: key,
        );
      }
      expect(() => ModelMetadata.parse('nie je json'), throwsA(isA<ModelException>()));
    });
  });

  group('labels', () {
    String labels(Object? dishes, {String id = 'food_classifier_v1', int format = 1}) =>
        jsonEncode({'format': format, 'model_id': id, 'dishes': dishes});
    Map<String, Object?> dish(List<int> classes) =>
        {'id': 'a', 'name_en': 'A', 'name_sk': null, 'classes': classes, 'foods': [], 'recipe': null};

    test('Slovak names are used, others keep the original', () {
      final dishes = DishLabel.parseAll(
        File('$modelDirectory/labels.json').readAsStringSync(),
        testMetadata(),
      );
      DishLabel find(String id) => dishes.firstWhere((d) => d.id == id);
      expect(find('goulash').displayName, 'Guláš');
      expect(find('bryndzove_halusky').displayName, 'Bryndzové halušky');
      expect(dishes.where((d) => d.localizedName == null).first.displayName, isNotEmpty);
      // Class 0 is the background; it is not a dish.
      expect(dishes.any((d) => d.classes.contains(0)), isFalse);
      expect(dishes.any((d) => RegExp(r'^/[gm]/').hasMatch(d.name)), isFalse);
    });

    test('of another model or with wrong classes are refused', () {
      final m = testMetadata();
      for (final source in [
        labels([dish([1])], id: 'iny_model'),
        labels([dish([1])], format: 2),
        labels([dish([2024])]),
        labels([dish([])]),
        labels([]),
        '{',
      ]) {
        expect(() => DishLabel.parseAll(source, m), throwsA(isA<ModelException>()));
      }
    });
  });

  group('decoding', () {
    final m = testMetadata(change: (j) => j['class_count'] = 4);
    const dishes = [
      DishLabel(id: 'a', name: 'A', localizedName: 'Á', classes: [1]),
      DishLabel(id: 'b', name: 'B', classes: [2, 3], foodKeys: ['ryza'], recipeKey: 'r'),
    ];

    test('quantised output', () {
      final p = PredictionDecoder.probabilities(Uint8List.fromList([0, 128, 64, 64]), m);
      expect(p, [0, 0.5, 0.25, 0.25]);
    });

    test('softmax is applied to logits only', () {
      final logits = testMetadata(change: (j) => j
        ..['class_count'] = 4
        ..['output_dtype'] = 'float32'
        ..['output_activation'] = 'none');
      final bytes = Float32List.fromList([1, 2, 3, 1000]).buffer.asUint8List();
      final p = PredictionDecoder.probabilities(bytes, logits);
      expect(p.reduce((a, b) => a + b), closeTo(1, 1e-9));
      expect(p.last, closeTo(1, 1e-9));
      final two = PredictionDecoder.softmax([0, log(3)]);
      expect(two[1], closeTo(0.75, 1e-12));
    });

    test('wrong size and invalid numbers are errors', () {
      expect(
        () => PredictionDecoder.probabilities(Uint8List(3), m),
        throwsA(isA<ModelException>()),
      );
      final f = testMetadata(change: (j) => j
        ..['class_count'] = 1
        ..['output_dtype'] = 'float32');
      expect(
        () => PredictionDecoder.probabilities(
          Float32List.fromList([double.nan]).buffer.asUint8List(),
          f,
        ),
        throwsA(isA<ModelException>()),
      );
    });

    test('classes of one dish add up, ranks follow the score', () {
      final top = PredictionDecoder.top([0.1, 0.3, 0.2, 0.25], dishes, 5);
      expect([for (final t in top) t.foodId], ['b', 'a']);
      expect(top.first.confidence, closeTo(0.45, 1e-9));
      expect([for (final t in top) t.rank], [1, 2]);
      expect(top.first.typicalFoodKeys, ['ryza']);
      expect(top.last.localizedLabel, 'Á');
      expect(PredictionDecoder.top([0, 0.3, 0.2, 0.25], dishes, 1), hasLength(1));
      expect(PredictionDecoder.top([1, 0, 0, 0], dishes, 5), isEmpty);
    });

    test('limits decide about certainty', () {
      RecognitionCertainty of(double confidence) => PredictionDecoder.certainty([
            FoodPrediction(
              foodId: 'a',
              label: 'A',
              localizedLabel: 'A',
              confidence: confidence,
              rank: 1,
            ),
          ], m);
      expect(of(m.uncertainBelow), RecognitionCertainty.confident);
      expect(of(m.uncertainBelow - 0.01), RecognitionCertainty.uncertain);
      expect(of(m.rejectBelow), RecognitionCertainty.uncertain);
      expect(of(m.rejectBelow - 0.01), RecognitionCertainty.unrecognized);
      expect(PredictionDecoder.certainty(const [], m), RecognitionCertainty.unrecognized);
    });

    test('predictions survive JSON', () {
      final p = PredictionDecoder.top([0.1, 0.3, 0.2, 0.25], dishes, 1).single;
      final back = FoodPrediction.fromJson(
        jsonDecode(jsonEncode(p.toJson())) as Map<String, Object?>,
      );
      expect(back.toJson(), p.toJson());
    });
  });
}
