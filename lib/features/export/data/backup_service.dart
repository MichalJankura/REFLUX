import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/services/photo_storage.dart';
import '../../../data/database/app_database.dart';
import '../../../data/migrations/migrations.dart';

/// A backup that passed all checks and can be restored.
class ParsedBackup {
  const ParsedBackup({
    required this.schemaVersion,
    required this.createdAt,
    required this.tables,
    required this.photos,
  });

  final int schemaVersion;
  final DateTime createdAt;

  /// Table name to raw rows, limited to tables and columns this app knows.
  final Map<String, List<Map<String, Object?>>> tables;
  final Map<String, Uint8List> photos;

  int count(String table) => tables[table]?.length ?? 0;
}

enum RestoreMode {
  /// Keeps everything that exists and adds what is missing.
  merge,

  /// Deletes current data first.
  replace,
}

/// Full backup as ZIP: `manifest.json`, `data.json` and `photos/`.
class BackupService {
  const BackupService(this._db, this._photos);

  final AppDatabase _db;
  final PhotoStorage _photos;

  static const appId = 'reflux_diary';
  static const formatVersion = 1;

  /// Limits against damaged or hostile archives.
  static const _maxEntries = 20000;
  static const _maxUnpacked = 1024 * 1024 * 1024;

  /// Child table to its parent and the column that points there.
  static const _children = {
    'meal_ingredients': ('meals', 'meal_id'),
    'recipe_ingredients': ('recipes', 'recipe_id'),
    'recipe_user_data': ('recipes', 'recipe_id'),
    'planned_meal_ingredients': ('planned_meals', 'planned_meal_id'),
  };

  List<TableInfo> get _tables => _db.allTables.toList();

  static bool _hasTombstones(TableInfo t) => t.columnsByName.containsKey('deleted_at');

  Future<Uint8List> create({DateTime? now}) async {
    final tables = <String, List<Map<String, Object?>>>{};
    // One transaction, so the backup is a consistent snapshot.
    await _db.transaction(() async {
      for (final t in _tables) {
        final name = t.actualTableName;
        // What the user deleted must not come back through a backup.
        final where = _hasTombstones(t)
            ? ' WHERE deleted_at IS NULL'
            : switch (_children[name]) {
                (final parent, final column) =>
                  ' WHERE "$column" IN (SELECT id FROM "$parent" WHERE deleted_at IS NULL)',
                null => '',
              };
        final rows = await _db.customSelect('SELECT * FROM "$name"$where').get();
        tables[name] = [for (final r in rows) r.data];
      }
    });

    final data = utf8.encode(jsonEncode({'tables': tables}));
    final archive = Archive()
      ..addFile(ArchiveFile.bytes('data.json', data));
    final referenced = _photoNames(tables);
    var photoCount = 0;
    for (final name in referenced) {
      final bytes = await _photos.read(name);
      if (bytes == null) continue;
      archive.addFile(ArchiveFile.bytes('photos/$name', bytes));
      photoCount++;
    }
    final manifest = utf8.encode(jsonEncode({
      'app': appId,
      'formatVersion': formatVersion,
      'schemaVersion': _db.schemaVersion,
      'createdAt': (now ?? DateTime.now()).toUtc().toIso8601String(),
      'dataSha256': sha256.convert(data).toString(),
      'photoCount': photoCount,
    }));
    archive.addFile(ArchiveFile.bytes('manifest.json', manifest));
    return Uint8List.fromList(ZipEncoder().encode(archive));
  }

  static Set<String> _photoNames(Map<String, List<Map<String, Object?>>> tables) => {
        for (final (table, column) in const [('meals', 'photo_path'), ('recipes', 'image_path')])
          for (final row in tables[table] ?? const <Map<String, Object?>>[])
            if (row[column] case final String name) name,
      };

  /// Reads and fully validates a backup without touching stored data.
  ParsedBackup parse(Uint8List bytes) {
    try {
      return _parse(bytes);
    } on AppException {
      rethrow;
    } catch (e) {
      throw BackupException('Súbor nie je platná záloha alebo je poškodený.', cause: e);
    }
  }

  ParsedBackup _parse(Uint8List bytes) {
    final archive = ZipDecoder().decodeBytes(bytes);
    if (archive.length > _maxEntries ||
        archive.fold(0, (sum, f) => sum + f.size) > _maxUnpacked) {
      throw const BackupException('Záloha je príliš veľká.');
    }
    Uint8List file(String name) =>
        archive.findFile(name)?.readBytes() ??
        (throw const BackupException('Súbor nie je zálohou aplikácie Reflux Diary.'));

    final manifest = jsonDecode(utf8.decode(file('manifest.json')));
    if (manifest is! Map || manifest['app'] != appId) {
      throw const BackupException('Súbor nie je zálohou aplikácie Reflux Diary.');
    }
    final format = manifest['formatVersion'];
    final schema = manifest['schemaVersion'];
    if (format is! int || schema is! int || schema < 1) {
      throw const BackupException('Záloha má neplatný popis.');
    }
    if (format > formatVersion || schema > currentSchemaVersion) {
      throw const BackupException(
          'Záloha je z novšej verzie aplikácie. Najprv aplikáciu aktualizuj.');
    }
    final data = file('data.json');
    if (sha256.convert(data).toString() != manifest['dataSha256']) {
      throw const BackupException('Záloha je poškodená, kontrolný súčet nesedí.');
    }
    final raw = (jsonDecode(utf8.decode(data)) as Map)['tables'] as Map;
    final tables = {
      for (final t in _tables)
        t.actualTableName: [
          for (final row in (raw[t.actualTableName] ?? const <Object?>[]) as List)
            _validRow(t, row as Map),
        ],
    };

    final photos = <String, Uint8List>{};
    for (final f in archive) {
      if (!f.isFile || !f.name.startsWith('photos/')) continue;
      final name = f.name.substring('photos/'.length);
      if (!LocalPhotoStorage.isSafeName(name)) {
        throw const BackupException('Záloha obsahuje neplatný názov súboru.');
      }
      photos[name] = f.readBytes()!;
    }
    return ParsedBackup(
      schemaVersion: schema,
      createdAt: DateTime.parse(manifest['createdAt'] as String).toLocal(),
      tables: tables,
      photos: photos,
    );
  }

  static Map<String, Object?> _validRow(TableInfo table, Map<Object?, Object?> row) {
    final result = <String, Object?>{};
    for (final column in table.$columns) {
      final name = column.$name;
      if (!row.containsKey(name)) {
        // Added by a later schema version: the default applies.
        if (column.requiredDuringInsert) _invalid(table);
        continue;
      }
      final value = row[name];
      final ok = value == null
          ? column.$nullable
          : switch (column.type) {
              DriftSqlType.int => value is int,
              DriftSqlType.bool => value == 0 || value == 1,
              DriftSqlType.double => value is num && value.isFinite,
              DriftSqlType.dateTime => value is String && DateTime.tryParse(value) != null,
              DriftSqlType.string => value is String,
              _ => false,
            };
      if (!ok) _invalid(table);
      result[name] = value;
    }
    return result;
  }

  static Never _invalid(TableInfo table) =>
      throw BackupException('Záloha obsahuje neplatné údaje (${table.actualTableName}).');

  /// Applies [backup] in one transaction: either everything or nothing.
  Future<void> restore(ParsedBackup backup, RestoreMode mode) async {
    final existingPhotos = (await _photos.list()).toSet();
    final written = <String>[];
    try {
      for (final MapEntry(:key, :value) in backup.photos.entries) {
        // Names are UUIDs, an existing one is the same photo.
        if (existingPhotos.contains(key)) continue;
        await _photos.write(key, value);
        written.add(key);
      }
      await _db.transaction(() => _writeRows(backup, mode));
    } catch (e) {
      for (final name in written) {
        await _photos.delete(name);
      }
      if (e is AppException) rethrow;
      throw BackupException('Zálohu sa nepodarilo obnoviť. Pôvodné údaje zostali.', cause: e);
    }
    if (mode == RestoreMode.replace) await deleteOrphanPhotos();
  }

  Future<void> _writeRows(ParsedBackup backup, RestoreMode mode) async {
    if (mode == RestoreMode.replace) {
      for (final t in _tables.reversed) {
        await _db.delete(t).go();
      }
    }
    // In merge mode, children are only added to parents that come from the
    // backup; otherwise an edited meal would get its old ingredients back.
    final keptParents = <String, Set<Object?>>{};
    for (final t in _tables) {
      final name = t.actualTableName;
      var rows = backup.tables[name]!;
      if (mode == RestoreMode.merge) {
        if (_hasTombstones(t)) {
          await _db.batch((b) {
            for (final row in rows) {
              b.customStatement(
                'DELETE FROM "$name" WHERE id = ? AND deleted_at IS NOT NULL',
                [row['id']],
              );
            }
          });
          final ids = await _db.customSelect('SELECT id FROM "$name"').get();
          keptParents[name] = {for (final r in ids) r.data['id']};
        }
        // User data of a recipe has its own key and is added when missing.
        if (_children[name] case (final parent, final column) when name != 'recipe_user_data') {
          rows = [
            for (final row in rows)
              if (!keptParents[parent]!.contains(row[column])) row,
          ];
        }
      }
      await _db.batch((b) {
        for (final row in rows) {
          final columns = row.keys.map((c) => '"$c"').join(', ');
          final marks = List.filled(row.length, '?').join(', ');
          b.customStatement(
            'INSERT ${mode == RestoreMode.merge ? 'OR IGNORE ' : ''}'
            'INTO "$name" ($columns) VALUES ($marks)',
            row.values.toList(),
            [TableUpdate.onTable(t, kind: UpdateKind.insert)],
          );
        }
      });
    }
  }

  /// Removes photos that no meal or recipe uses any more.
  Future<int> deleteOrphanPhotos() async {
    final used = {
      for (final (table, column) in const [('meals', 'photo_path'), ('recipes', 'image_path')])
        for (final row in await _db
            .customSelect('SELECT "$column" AS photo FROM "$table" '
                'WHERE "$column" IS NOT NULL AND deleted_at IS NULL')
            .get())
          row.data['photo'],
    };
    var removed = 0;
    for (final name in await _photos.list()) {
      if (used.contains(name)) continue;
      await _photos.delete(name);
      removed++;
    }
    return removed;
  }
}
