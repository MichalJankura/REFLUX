import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart' show getCrc32;
import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:reflux_diary/features/food_scanner/data/image_preprocessor.dart';
import 'package:reflux_diary/features/food_scanner/domain/food_recognition.dart';
import 'package:reflux_diary/features/food_scanner/domain/model_package.dart';

import '../support/model.dart';

void main() {
  /// Left half red, right half blue, top left corner green.
  img.Image marked({int width = 40, int height = 20}) {
    final image = img.Image(width: width, height: height);
    for (final p in image) {
      p.setRgb(p.x < width / 2 ? 255 : 0, 0, p.x < width / 2 ? 0 : 255);
      if (p.x < width / 4 && p.y < height / 4) p.setRgb(0, 255, 0);
    }
    return image;
  }

  List<int> pixel(Uint8List input, int size, int x, int y) =>
      input.sublist((y * size + x) * 3, (y * size + x) * 3 + 3);

  test('matches the Python reference byte for byte', () {
    final image = ImagePreprocessor.decode(
      File('test/fixtures/recognition/plate.png').readAsBytesSync(),
    );
    final parity = jsonDecode(
      File('test/fixtures/recognition/parity.json').readAsStringSync(),
    ) as Map<String, Object?>;
    for (final c in (parity['cases']! as List).cast<Map<String, Object?>>()) {
      final input = ImagePreprocessor.toInput(
        image,
        testMetadata(change: (m) {
          m['preprocessing'] = {
            'crop': c['crop'],
            'crop_fraction': c['crop_fraction'],
            'resize': 'area_average',
          };
        }),
      );
      expect(input.sublist(0, 12), c['first_pixels'], reason: '$c');
      expect(sha256.convert(input).toString(), c['input_sha256'], reason: '${c['crop']}');
    }
  });

  test('channels stay in RGB order and in 0–255', () {
    final m = testMetadata();
    final input = ImagePreprocessor.toInput(marked(), m);
    expect(input, hasLength(192 * 192 * 3));
    expect(pixel(input, 192, 10, 10), [0, 255, 0]);
    expect(pixel(input, 192, 10, 180), [255, 0, 0]);
    expect(pixel(input, 192, 180, 180), [0, 0, 255]);
  });

  test('EXIF orientation is applied', () {
    // Orientation 6: the camera was turned, the picture has to be rotated
    // by 90° clockwise, so its top left corner ends up at the top right.
    final upright = marked(width: 64, height: 64);
    final photo = marked(width: 64, height: 64)..exif.imageIfd.orientation = 6;
    final decoded = ImagePreprocessor.decode(img.encodeJpg(photo, quality: 100));
    final plain = ImagePreprocessor.decode(img.encodeJpg(upright, quality: 100));
    final m = testMetadata();
    final green = pixel(ImagePreprocessor.toInput(decoded, m), 192, 180, 12);
    expect(green[1], greaterThan(200));
    expect(green[0], lessThan(60));
    expect(pixel(ImagePreprocessor.toInput(plain, m), 192, 12, 12)[1], greaterThan(200));
  });

  test('a turned photo swaps its sides', () {
    final photo = marked(width: 60, height: 30)..exif.imageIfd.orientation = 8;
    final decoded = ImagePreprocessor.decode(img.encodeJpg(photo));
    expect((decoded.width, decoded.height), (30, 60));
  });

  test('transparent, grey and tiny pictures work', () {
    final m = testMetadata();
    final transparent = img.Image(width: 8, height: 8, numChannels: 4)
      ..clear(img.ColorRgba8(200, 100, 50, 128));
    final grey = img.Image(width: 5, height: 9, numChannels: 1);
    for (final p in grey) {
      p.r = 77;
    }
    final a = ImagePreprocessor.toInput(ImagePreprocessor.decode(img.encodePng(transparent)), m);
    final b = ImagePreprocessor.toInput(ImagePreprocessor.decode(img.encodePng(grey)), m);
    final c = ImagePreprocessor.toInput(img.Image(width: 1, height: 1), m);
    expect(pixel(a, 192, 96, 96), [200, 100, 50]);
    expect(pixel(b, 192, 96, 96), [77, 77, 77]);
    expect(c, hasLength(192 * 192 * 3));
  });

  test('centre crop ignores the edges', () {
    final wide = img.Image(width: 90, height: 30);
    for (final p in wide) {
      p.setRgb(p.x >= 30 && p.x < 60 ? 255 : 0, 0, 0);
    }
    final input = ImagePreprocessor.toInput(
      wide,
      testMetadata(change: (m) => m['preprocessing'] = {
            'crop': 'center',
            'crop_fraction': 1.0,
            'resize': 'area_average',
          }),
    );
    expect([for (var i = 0; i < input.length; i += 3) input[i]].every((r) => r == 255), isTrue);
  });

  test('broken and foreign files give a clear error', () {
    final jpg = img.encodeJpg(marked(width: 200, height: 200));
    for (final (name, bytes) in [
      ('empty', Uint8List(0)),
      ('text', Uint8List.fromList(utf8.encode('toto nie je obrázok'))),
      ('header only', Uint8List.sublistView(jpg, 0, 20)),
      ('zip', Uint8List.fromList([0x50, 0x4b, 3, 4, 0, 0, 0, 0, 0, 0, 0, 0])),
    ]) {
      expect(
        () => ImagePreprocessor.decode(bytes),
        throwsA(isA<RecognitionException>()),
        reason: name,
      );
    }
  });

  test('huge pictures are refused before they are unpacked', () {
    // A valid PNG header that claims 10 000 × 10 000 pixels.
    final png = img.encodePng(img.Image(width: 1, height: 1));
    ByteData.sublistView(png)
      ..setUint32(16, 10000)
      ..setUint32(20, 10000)
      ..setUint32(29, getCrc32(png.sublist(12, 29)));
    expect(
      () => ImagePreprocessor.decode(png),
      throwsA(isA<RecognitionException>().having((e) => e.message, 'message', contains('veľká'))),
    );
  });

  test('crop modes known to the metadata are implemented', () {
    expect(CropMode.values.map((c) => c.name), ['none', 'center']);
  });
}
