import 'dart:io';

import 'package:camera_platform_interface/camera_platform_interface.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../errors/app_exception.dart';
import '../widgets/camera_capture_page.dart';

/// Gets a photo from the camera or from files. Returns a temporary path.
abstract class PhotoPicker {
  Future<bool> isCameraAvailable();
  Future<String?> takePhoto(BuildContext context);
  Future<String?> pickImage();
}

class SystemPhotoPicker implements PhotoPicker {
  SystemPhotoPicker() : _picker = ImagePicker();

  final ImagePicker _picker;

  // Large enough for recognition later, small enough for backups.
  static const _maxSize = 1600.0;
  static const _quality = 85;

  @override
  Future<bool> isCameraAvailable() async {
    if (!Platform.isWindows) return Platform.isAndroid || Platform.isIOS;
    try {
      return (await CameraPlatform.instance.availableCameras()).isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<String?> takePhoto(BuildContext context) async {
    if (Platform.isWindows) {
      return Navigator.of(context, rootNavigator: true).push<String>(
        MaterialPageRoute(fullscreenDialog: true, builder: (_) => const CameraCapturePage()),
      );
    }
    return _pick(ImageSource.camera);
  }

  @override
  Future<String?> pickImage() => _pick(ImageSource.gallery);

  Future<String?> _pick(ImageSource source) async {
    try {
      final file = await _picker.pickImage(
        source: source,
        maxWidth: _maxSize,
        maxHeight: _maxSize,
        imageQuality: _quality,
      );
      return file?.path;
    } catch (e) {
      throw AppException(
        source == ImageSource.camera
            ? 'Fotoaparát sa nepodarilo otvoriť. Skontroluj povolenie v nastaveniach.'
            : 'Fotografiu sa nepodarilo vybrať.',
        cause: e,
      );
    }
  }
}
