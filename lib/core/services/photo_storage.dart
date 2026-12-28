import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;

import '../errors/app_exception.dart';
import '../utils/ids.dart';

/// Stores photos and refers to them by file name, never by absolute path, so
/// references survive backups, reinstalls and a later move to cloud storage.
abstract class PhotoStorage {
  Future<String> import(String sourcePath);
  Future<void> write(String name, Uint8List bytes);
  Future<Uint8List?> read(String name);
  Future<List<String>> list();
  Future<void> delete(String name);
  Future<void> deleteAll();

  /// Local file for display, or null when the photo is missing.
  File? resolve(String? name);
}

class LocalPhotoStorage implements PhotoStorage {
  LocalPhotoStorage(this.directory);

  final Directory directory;

  static const _extensions = {'.jpg', '.jpeg', '.png', '.webp', '.heic', '.gif', '.bmp'};

  /// Rejects anything that could point outside the photo directory.
  static bool isSafeName(String name) =>
      RegExp(r'^[A-Za-z0-9_-]+\.[A-Za-z0-9]+$').hasMatch(name) &&
      _extensions.contains(p.extension(name).toLowerCase());

  File _file(String name) => File(p.join(directory.path, name));

  @override
  Future<String> import(String sourcePath) async {
    final ext = p.extension(sourcePath).toLowerCase();
    if (!_extensions.contains(ext)) {
      throw const ValidationException('Tento formát obrázka nie je podporovaný.');
    }
    final name = '${newId()}$ext';
    try {
      await directory.create(recursive: true);
      await File(sourcePath).copy(_file(name).path);
    } on FileSystemException catch (e) {
      throw StorageException('Fotografiu sa nepodarilo uložiť.', cause: e);
    }
    return name;
  }

  @override
  Future<void> write(String name, Uint8List bytes) async {
    if (!isSafeName(name)) throw const BackupException('Neplatný názov fotografie.');
    await directory.create(recursive: true);
    await _file(name).writeAsBytes(bytes, flush: true);
  }

  @override
  Future<Uint8List?> read(String name) async {
    final file = resolve(name);
    return file?.readAsBytes();
  }

  @override
  Future<List<String>> list() async {
    if (!directory.existsSync()) return const [];
    return [
      await for (final entity in directory.list())
        if (entity is File && isSafeName(p.basename(entity.path))) p.basename(entity.path),
    ];
  }

  @override
  Future<void> delete(String name) async {
    final file = resolve(name);
    if (file == null) return;
    try {
      await file.delete();
    } on FileSystemException {
      // Best effort: a locked file is removed by the next full wipe.
    }
  }

  @override
  Future<void> deleteAll() async {
    for (final name in await list()) {
      await delete(name);
    }
  }

  @override
  File? resolve(String? name) {
    if (name == null || !isSafeName(name)) return null;
    final file = _file(name);
    return file.existsSync() ? file : null;
  }
}
