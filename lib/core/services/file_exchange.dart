import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';

import '../errors/app_exception.dart';

/// Moves files between the app and places the user picks.
abstract class FileExchange {
  /// Returns false when the user cancelled.
  Future<bool> save({required String name, required Uint8List bytes, required String mimeType});

  /// Returns null when the user cancelled.
  Future<Uint8List?> pick({required List<String> extensions, int maxBytes});
}

class SystemFileExchange implements FileExchange {
  const SystemFileExchange();

  @override
  Future<bool> save({
    required String name,
    required Uint8List bytes,
    required String mimeType,
  }) async {
    try {
      final uri = await FilePicker.saveFile(fileName: name, bytes: bytes, mimeType: mimeType);
      return uri != null;
    } catch (e) {
      throw StorageException('Súbor sa nepodarilo uložiť.', cause: e);
    }
  }

  @override
  Future<Uint8List?> pick({
    required List<String> extensions,
    int maxBytes = 500 * 1024 * 1024,
  }) async {
    final file = await FilePicker.pickFile(type: FileType.custom, allowedExtensions: extensions);
    if (file == null) return null;
    final length = await file.length();
    if (length != null && length > maxBytes) {
      throw const ValidationException('Súbor je príliš veľký.');
    }
    try {
      return await file.readAsBytes();
    } catch (e) {
      throw StorageException('Súbor sa nepodarilo načítať.', cause: e);
    }
  }
}
