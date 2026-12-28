import 'dart:async';

import 'package:camera_platform_interface/camera_platform_interface.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/tr.dart';
import 'widgets.dart';

/// Webcam capture for Windows, where there is no system camera dialog.
/// Pops with the path of the photo, or null when cancelled.
class CameraCapturePage extends StatefulWidget {
  const CameraCapturePage({super.key});

  @override
  State<CameraCapturePage> createState() => _CameraCapturePageState();
}

class _CameraCapturePageState extends State<CameraCapturePage> {
  final _camera = CameraPlatform.instance;
  int? _id;
  double _aspect = 16 / 9;
  bool _ready = false;
  bool _busy = false;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    try {
      final cameras = await _camera.availableCameras();
      if (cameras.isEmpty) throw StateError('no camera');
      final id = await _camera.createCameraWithSettings(
        cameras.first,
        const MediaSettings(resolutionPreset: ResolutionPreset.high),
      );
      _id = id;
      final initialized = _camera.onCameraInitialized(id).first;
      await _camera.initializeCamera(id);
      final event = await initialized.timeout(const Duration(seconds: 10));
      if (!mounted) {
        await _camera.dispose(id);
        return;
      }
      setState(() {
        if (event.previewHeight > 0) _aspect = event.previewWidth / event.previewHeight;
        _ready = true;
      });
    } catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  Future<void> _capture() async {
    setState(() => _busy = true);
    try {
      final file = await _camera.takePicture(_id!);
      if (mounted) Navigator.pop(context, file.path);
    } catch (_) {
      showAppMessage(tr('Fotografiu sa nepodarilo vytvoriť.'));
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void dispose() {
    if (_id case final id?) unawaited(_camera.dispose(id).catchError((_) {}));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            Center(
              child: _error != null
                  ? Theme(
                      data: ThemeData.dark().copyWith(extensions: [AppColors.dark]),
                      child: AppEmptyState(
                        icon: Icons.no_photography_rounded,
                        title: tr('Kamera nie je dostupná'),
                        message: tr('Skontroluj pripojenie kamery a povolenie v nastaveniach '
                            'Windows, alebo vyber fotografiu zo súboru.'),
                      ),
                    )
                  : _ready
                      ? AspectRatio(aspectRatio: _aspect, child: _camera.buildPreview(_id!))
                      : const AppProgressIndicator(color: Colors.white),
            ),
            Positioned(
              top: Space.l,
              left: Space.l,
              child: AppIconButton(
                icon: Icons.close_rounded,
                tooltip: tr('Zavrieť'),
                color: Colors.white,
                onPressed: () => Navigator.pop(context),
              ),
            ),
            if (_ready)
              Positioned(
                bottom: Space.xxl,
                left: 0,
                right: 0,
                child: Center(
                  child: AppButton(
                    label: tr('Odfotiť'),
                    icon: Icons.camera_alt_rounded,
                    isLoading: _busy,
                    onPressed: _capture,
                  ),
                ),
              ),
          ],
        ),
      );
}
