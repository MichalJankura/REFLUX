import 'dart:typed_data';

import 'package:image/image.dart' as img;

import '../domain/food_recognition.dart';
import '../domain/model_package.dart';

/// Prepares a photo exactly as `ml/inference/predict.py` does. A mismatch
/// would not fail, it would only make the model look inaccurate.
abstract final class ImagePreprocessor {
  /// Larger pictures are refused before they are unpacked into memory.
  static const maxPixels = 80 * 1000 * 1000;

  /// Decodes JPEG, PNG or WebP and turns it upright.
  static img.Image decode(Uint8List bytes) {
    const unreadable = RecognitionException(
      'Tento obrázok sa nedá prečítať. Použi fotografiu vo formáte JPG alebo PNG.',
    );
    try {
      final decoder = img.findDecoderForData(bytes);
      final info = decoder?.startDecode(bytes);
      if (decoder == null || info == null) throw unreadable;
      if (info.width * info.height > maxPixels) {
        throw const RecognitionException('Fotografia je príliš veľká. Vyber menšiu.');
      }
      final image = decoder.decode(bytes, frame: 0);
      if (image == null || image.width == 0 || image.height == 0) throw unreadable;
      return img.bakeOrientation(image);
    } on RecognitionException {
      rethrow;
    } catch (e) {
      throw RecognitionException(unreadable.message, cause: e);
    }
  }

  /// RGB bytes of the input size, 0–255, row by row.
  static Uint8List toInput(img.Image source, ModelMetadata m) {
    final rgb = source.convert(format: img.Format.uint8, numChannels: 3);
    final pixels = rgb.getBytes(order: img.ChannelOrder.rgb);
    var cropWidth = source.width.toDouble();
    var cropHeight = source.height.toDouble();
    if (m.crop == CropMode.center) {
      cropWidth = cropHeight =
          (source.width < source.height ? source.width : source.height) * m.cropFraction;
    }
    return areaAverage(
      pixels,
      sourceWidth: source.width,
      sourceHeight: source.height,
      left: (source.width - cropWidth) / 2,
      top: (source.height - cropHeight) / 2,
      cropWidth: cropWidth,
      cropHeight: cropHeight,
      width: m.inputWidth,
      height: m.inputHeight,
    );
  }

  /// Every target pixel is the average of the area it covers, so fine detail
  /// is blended instead of skipped.
  static Uint8List areaAverage(
    Uint8List rgb, {
    required int sourceWidth,
    required int sourceHeight,
    required double left,
    required double top,
    required double cropWidth,
    required double cropHeight,
    required int width,
    required int height,
  }) {
    final columns = _spans(sourceWidth, left, cropWidth, width);
    final rows = _spans(sourceHeight, top, cropHeight, height);
    final result = Uint8List(width * height * 3);
    // One source row, already averaged horizontally.
    final line = Float64List(width * 3);
    final sums = Float64List(width * 3);
    for (var y = 0; y < height; y++) {
      sums.fillRange(0, sums.length, 0);
      final row = rows[y];
      for (var i = 0; i < row.weights.length; i++) {
        final offset = (row.first + i) * sourceWidth * 3;
        for (var x = 0; x < width; x++) {
          final span = columns[x];
          var r = 0.0, g = 0.0, b = 0.0;
          var p = offset + span.first * 3;
          final weights = span.weights;
          for (var j = 0; j < weights.length; j++, p += 3) {
            final w = weights[j];
            r += rgb[p] * w;
            g += rgb[p + 1] * w;
            b += rgb[p + 2] * w;
          }
          line[x * 3] = r;
          line[x * 3 + 1] = g;
          line[x * 3 + 2] = b;
        }
        final w = row.weights[i];
        for (var k = 0; k < sums.length; k++) {
          sums[k] += line[k] * w;
        }
      }
      final target = y * width * 3;
      for (var k = 0; k < sums.length; k++) {
        result[target + k] = (sums[k] + 0.5).floor().clamp(0, 255);
      }
    }
    return result;
  }

  static List<({int first, Float64List weights})> _spans(
    int source,
    double start,
    double length,
    int target,
  ) {
    final scale = length / target;
    return [
      for (var t = 0; t < target; t++)
        () {
          final from = start + t * scale;
          final to = start + (t + 1) * scale;
          final first = from.floor().clamp(0, source - 1);
          final last = (to.ceil() - 1).clamp(first, source - 1);
          final weights = Float64List(last - first + 1);
          for (var s = first; s <= last; s++) {
            final low = from > s ? from : s.toDouble();
            final high = to < s + 1 ? to : s + 1.0;
            weights[s - first] = high > low ? (high - low) / scale : 0;
          }
          return (first: first, weights: weights);
        }(),
    ];
  }

  /// Same formula as `self_test` in `ml/conversion/package_model.py`.
  static Uint8List selfTestPattern(int width, int height) {
    final result = Uint8List(width * height * 3);
    var p = 0;
    for (var y = 0; y < height; y++) {
      for (var x = 0; x < width; x++) {
        result[p++] = (x * 5 + y * 3) % 256;
        result[p++] = (x * y ~/ 8) % 256;
        result[p++] = (255 - x + y * 7) % 256;
      }
    }
    return result;
  }
}
