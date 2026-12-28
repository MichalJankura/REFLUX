import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/app_providers.dart';
import '../../core/errors/app_exception.dart';
import '../../core/l10n/tr.dart';
import '../../core/widgets/widgets.dart';

/// Shows a stored photo, or a quiet placeholder when it is missing.
class AppPhoto extends ConsumerWidget {
  const AppPhoto({
    required this.name,
    this.width,
    this.height,
    this.radius = Radii.m,
    this.placeholder = Icons.restaurant_rounded,
    super.key,
  });

  final String? name;
  final double? width;
  final double? height;
  final double radius;
  final IconData placeholder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final file = ref.watch(photoStorageProvider).resolve(name);
    final c = context.colors;
    final empty = Container(
      width: width,
      height: height,
      color: c.tint(c.accent),
      child: Icon(
        placeholder,
        size: ((height ?? width ?? 80) * 0.42).clamp(18, 44),
        color: c.accent.withValues(alpha: 0.75),
      ),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: file == null
          ? empty
          : Image.file(
              file,
              width: width,
              height: height,
              fit: BoxFit.cover,
              cacheWidth: ((width == null || !width!.isFinite ? 900 : width!) *
                      MediaQuery.devicePixelRatioOf(context))
                  .round(),
              semanticLabel: tr('Fotografia jedla'),
              errorBuilder: (_, _, _) => empty,
            ),
    );
  }
}

/// Lets the user take or import a photo and stores it privately.
/// Returns the stored file name, or null when cancelled.
Future<String?> choosePhoto(BuildContext context, WidgetRef ref) async {
  final picker = ref.read(photoPickerProvider);
  try {
    var useCamera = false;
    if (await picker.isCameraAvailable()) {
      if (!context.mounted) return null;
      final choice = await showAppSheet<bool>(
        context,
        maxWidth: 380,
        (context) => AppBottomSheet(
          title: tr('Pridať fotografiu'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppButton(
                label: tr('Odfotiť'),
                icon: Icons.camera_alt_rounded,
                onPressed: () => Navigator.pop(context, true),
              ),
              const SizedBox(height: Space.m),
              AppButton(
                label: tr('Vybrať zo súborov'),
                icon: Icons.photo_library_rounded,
                style: AppButtonStyle.secondary,
                onPressed: () => Navigator.pop(context, false),
              ),
            ],
          ),
        ),
      );
      if (choice == null) return null;
      useCamera = choice;
    }
    if (!context.mounted) return null;
    return await importPhoto(context, ref, fromCamera: useCamera);
  } catch (e) {
    showAppMessage(tr(userMessageFor(e)));
    return null;
  }
}

/// Same as [choosePhoto] when the source is already known.
Future<String?> importPhoto(
  BuildContext context,
  WidgetRef ref, {
  required bool fromCamera,
}) async {
  final picker = ref.read(photoPickerProvider);
  final storage = ref.read(photoStorageProvider);
  try {
    final path = fromCamera ? await picker.takePhoto(context) : await picker.pickImage();
    return path == null ? null : await storage.import(path);
  } catch (e) {
    showAppMessage(tr(userMessageFor(e)));
    return null;
  }
}

/// Photo slot of an editor.
class PhotoField extends ConsumerWidget {
  const PhotoField({required this.name, required this.onChanged, super.key});

  final String? name;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasPhoto = ref.watch(photoStorageProvider).resolve(name) != null;
    Future<void> choose() async {
      final picked = await choosePhoto(context, ref);
      if (picked != null) onChanged(picked);
    }

    if (!hasPhoto) {
      return AppButton(
        label: tr('Pridať fotografiu'),
        icon: Icons.add_a_photo_rounded,
        style: AppButtonStyle.secondary,
        expand: true,
        onPressed: choose,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppPhoto(name: name, height: 190, width: double.infinity),
        const SizedBox(height: Space.s),
        Row(
          children: [
            Expanded(
              child: AppButton(
                label: tr('Zmeniť'),
                small: true,
                style: AppButtonStyle.secondary,
                onPressed: choose,
              ),
            ),
            const SizedBox(width: Space.s),
            Expanded(
              child: AppButton(
                label: tr('Odstrániť'),
                small: true,
                style: AppButtonStyle.destructive,
                onPressed: () => onChanged(null),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
