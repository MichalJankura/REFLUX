import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:reflux_diary/core/errors/app_exception.dart';
import 'package:reflux_diary/core/extensions/date_time_x.dart';
import 'package:reflux_diary/core/services/photo_storage.dart';
import 'package:reflux_diary/core/utils/csv.dart';
import 'package:reflux_diary/data/database/app_database.dart';
import 'package:reflux_diary/features/analytics/domain/analytics_engine.dart';
import 'package:reflux_diary/features/analytics/domain/analytics_models.dart';
import 'package:reflux_diary/features/export/data/backup_service.dart';
import 'package:reflux_diary/features/export/data/pdf_report.dart';
import 'package:reflux_diary/features/export/domain/csv_exports.dart';
import 'package:reflux_diary/features/food_diary/data/local_meal_repository.dart';
import 'package:reflux_diary/features/settings/data/local_settings_repository.dart';
import 'package:reflux_diary/features/settings/domain/app_settings.dart';
import 'package:reflux_diary/shared/models/nutrition.dart';

import '../support/builders.dart';

void main() {
  setUpAll(() => initializeDateFormatting('sk'));
  final noon = DateTime(2026, 4, 6, 12, 30);
  final range = DateRange(DateTime(2026, 4, 1), DateTime(2026, 4, 30));

  group('csv', () {
    String build(CsvKind kind, List meals) => CsvExporter(
          meals: meals.cast(),
          symptoms: [symptom(noon.add(const Duration(hours: 1)))],
          plan: [planned(noon.startOfDay)],
          range: range,
        ).build(kind);

    test('special characters survive and rows have equal length', () {
      final nasty = meal(noon, name: 'Kaša; "extra"', notes: 'riadok 1\nriadok 2');
      for (final kind in CsvKind.values) {
        final rows = decodeCsv(build(kind, [nasty]));
        expect(rows, hasLength(kind == CsvKind.history ? 3 : 2), reason: kind.name);
        expect({for (final r in rows) r.length}, hasLength(1), reason: kind.name);
      }
      expect(decodeCsv(build(CsvKind.meals, [nasty]))[1][3], 'Kaša; "extra"');
    });

    test('spreadsheet formulas in user text are neutralised', () {
      final rows = decodeCsv(build(CsvKind.meals, [meal(noon, name: '=1+1')]));
      expect(rows[1][3], "'=1+1");
    });

    test('unknown nutrition is blank and flagged', () {
      final m = meal(noon, ingredients: [ingredient('?', values: Nutrition.unknown)]);
      final rows = decodeCsv(build(CsvKind.nutrition, [m]));
      expect(rows[1][2], '');
      expect(rows[1].last, 'nie');
    });

    test('records outside the period are left out', () {
      final rows = decodeCsv(build(CsvKind.meals, [meal(DateTime(2026, 5, 2))]));
      expect(rows, hasLength(1));
    });
  });

  group('pdf report', () {
    Future<Uint8List> build(List meals, List symptoms) async => PdfReport(
          engine: AnalyticsEngine(
            meals: meals.cast(),
            symptoms: symptoms.cast(),
            window: const Duration(hours: 4),
          ),
          profile: null,
          options: ReportOptions(range: range),
          regular: ByteData.sublistView(await File('assets/fonts/Roboto-Regular.ttf').readAsBytes()),
          bold: ByteData.sublistView(await File('assets/fonts/Roboto-Bold.ttf').readAsBytes()),
        ).build();

    test('is created for an empty period', () async {
      expect(String.fromCharCodes((await build([], [])).take(5)), '%PDF-');
    });

    test('is created for many records', () async {
      final bytes = await build(
        [
          for (var i = 0; i < 28; i++)
            for (final h in [8, 13, 19])
              meal(DateTime(2026, 4, 1 + i, h), notes: i.isEven ? 'Ľahké jedlo č. $i' : ''),
        ],
        [for (var i = 0; i < 28; i++) symptom(DateTime(2026, 4, 1 + i, 14), intensity: i % 11)],
      );
      expect(bytes.length, greaterThan(10000));
    });
  });

  group('backup', () {
    late AppDatabase db;
    late Directory dir;
    late LocalPhotoStorage photos;
    late BackupService service;

    setUp(() async {
      db = AppDatabase.memory();
      dir = await Directory.systemTemp.createTemp('reflux_backup');
      photos = LocalPhotoStorage(Directory('${dir.path}/photos'));
      service = BackupService(db, photos);
    });
    tearDown(() async {
      await db.close();
      await dir.delete(recursive: true);
    });

    Future<Uint8List> sample() async {
      await photos.write('foto-1.jpg', Uint8List.fromList([1, 2, 3]));
      final repo = LocalMealRepository(db);
      await repo.saveMeal(meal(noon, id: 'm1', name: 'Zo zálohy', photo: 'foto-1.jpg'));
      await repo.saveMeal(meal(noon, id: 'm2', name: 'Zmazané'));
      await repo.deleteMeal('m2');
      await LocalSettingsRepository(db)
          .saveSettings(const AppSettings().copyWith(symptomWindowHours: 6));
      return service.create();
    }

    test('restores records, photos and settings on a clean device', () async {
      final bytes = await sample();
      await db.wipe();
      await photos.deleteAll();
      final parsed = service.parse(bytes);
      expect((parsed.count('meals'), parsed.photos.length), (1, 1));
      await service.restore(parsed, RestoreMode.replace);
      final m = (await LocalMealRepository(db).getMeals()).single;
      expect((m.name, m.ingredients.length, m.consumedAt), ('Zo zálohy', 1, noon));
      expect(await photos.read('foto-1.jpg'), [1, 2, 3]);
      expect((await LocalSettingsRepository(db).getSettings()).symptomWindowHours, 6);
    });

    test('merge adds what is missing and never overwrites', () async {
      final bytes = await sample();
      final repo = LocalMealRepository(db);
      await repo.saveMeal(meal(noon, id: 'm1', name: 'Neskôr upravené', ingredients: []));
      await repo.saveMeal(meal(noon, id: 'm3', name: 'Nové'));
      await service.restore(service.parse(bytes), RestoreMode.merge);
      final names = {for (final m in await repo.getMeals()) m.id: m};
      expect(names.keys, {'m1', 'm3'});
      expect(names['m1']!.name, 'Neskôr upravené');
      expect(names['m1']!.ingredients, isEmpty);
    });

    test('merge brings back a record deleted after the backup', () async {
      final bytes = await sample();
      final repo = LocalMealRepository(db);
      await repo.deleteMeal('m1');
      await service.restore(service.parse(bytes), RestoreMode.merge);
      expect((await repo.getMeals()).single.ingredients, hasLength(1));
    });

    test('replace removes newer records', () async {
      final bytes = await sample();
      final repo = LocalMealRepository(db);
      await repo.saveMeal(meal(noon, id: 'm3'));
      await service.restore(service.parse(bytes), RestoreMode.replace);
      expect((await repo.getMeals()).single.id, 'm1');
    });

    Uint8List tamper(
      Uint8List bytes, {
      Map<String, Object?>? manifest,
      String Function(String)? data,
      Map<String, List<int>> extra = const {},
    }) {
      final source = ZipDecoder().decodeBytes(bytes);
      final result = Archive();
      for (final f in source) {
        var content = f.readBytes()!;
        if (f.name == 'manifest.json' && manifest != null) {
          content = utf8.encode(jsonEncode({
            ...jsonDecode(utf8.decode(content)) as Map<String, Object?>,
            ...manifest,
          }));
        }
        if (f.name == 'data.json' && data != null) {
          content = utf8.encode(data(utf8.decode(content)));
        }
        result.addFile(ArchiveFile.bytes(f.name, content));
      }
      extra.forEach((k, v) => result.addFile(ArchiveFile.bytes(k, v)));
      return Uint8List.fromList(ZipEncoder().encode(result));
    }

    test('damaged and foreign files are refused with a readable error', () async {
      final good = await sample();
      final empty = Uint8List.fromList(ZipEncoder().encode(Archive()));
      final cases = {
        'garbage': Uint8List.fromList([1, 2, 3, 4]),
        'empty': Uint8List(0),
        'other zip': empty,
        'truncated': Uint8List.sublistView(good, 0, good.length ~/ 2),
        'changed data': tamper(good, data: (d) => d.replaceFirst('Zo zálohy', 'Iné')),
        'other app': tamper(good, manifest: {'app': 'x'}),
        'newer schema': tamper(good, manifest: {'schemaVersion': 999}),
        'path traversal': tamper(good, extra: {
          'photos/../../evil.jpg': [1],
        }),
      };
      for (final MapEntry(:key, :value) in cases.entries) {
        expect(() => service.parse(value), throwsA(isA<BackupException>()), reason: key);
      }
      expect(await LocalMealRepository(db).getMeals(), hasLength(1));
    });

    test('a failed restore changes nothing', () async {
      await sample();
      final broken = ParsedBackup(
        schemaVersion: 2,
        createdAt: noon,
        photos: {'nova.jpg': Uint8List(3)},
        tables: {
          for (final t in db.allTables) t.actualTableName: const [],
          'meals': const [
            {'id': 'bad'},
          ],
        },
      );
      await expectLater(
        service.restore(broken, RestoreMode.replace),
        throwsA(isA<BackupException>()),
      );
      expect((await LocalMealRepository(db).getMeals()).single.id, 'm1');
      expect(await photos.list(), ['foto-1.jpg']);
    });

    test('unused photos are cleaned up, used ones stay', () async {
      await sample();
      await photos.write('stara.jpg', Uint8List(1));
      expect(await service.deleteOrphanPhotos(), 1);
      expect(await photos.list(), ['foto-1.jpg']);
    });
  });
}
