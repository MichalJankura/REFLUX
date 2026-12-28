import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/app_providers.dart';
import '../../../core/extensions/date_time_x.dart';
import '../../analytics/domain/analytics_engine.dart';
import '../../analytics/domain/analytics_models.dart';
import '../data/backup_service.dart';
import '../data/pdf_report.dart';
import '../domain/csv_exports.dart';

final backupServiceProvider = Provider<BackupService>(
  (ref) => BackupService(ref.watch(databaseProvider), ref.watch(photoStorageProvider)),
);

final exportControllerProvider = Provider<ExportController>(ExportController.new);

/// Builds files and hands them to the system save dialog. Every method returns
/// false when the user cancelled.
class ExportController {
  ExportController(this._ref);

  final Ref _ref;

  static String _stamp() => DateTime.now().dayKey;

  /// Whole history including today; empty diaries give today only.
  Future<DateRange> fullRange() async {
    final meals = await _ref.read(mealRepositoryProvider).getMeals();
    final symptoms = await _ref.read(symptomRepositoryProvider).getEntries();
    final plan = await _ref.read(plannerRepositoryProvider).getPlannedMeals();
    final days = [
      DateTime.now(),
      for (final m in meals) m.consumedAt,
      for (final s in symptoms) s.startedAt,
      for (final p in plan) p.day,
    ];
    DateTime pick(bool Function(DateTime, DateTime) better) =>
        days.reduce((a, b) => better(a, b) ? a : b).startOfDay;
    return DateRange(
      pick((a, b) => a.isBefore(b)),
      pick((a, b) => a.isAfter(b)).addDays(1),
    );
  }

  Future<bool> saveCsv(CsvKind kind, DateRange range) async {
    final content = CsvExporter(
      meals: await _ref.read(mealRepositoryProvider).getMeals(),
      symptoms: await _ref.read(symptomRepositoryProvider).getEntries(),
      plan: await _ref.read(plannerRepositoryProvider).getPlannedMeals(),
      range: range,
    ).build(kind);
    return _ref.read(fileExchangeProvider).save(
          name: 'reflux-diary-${kind.fileName}-${_stamp()}.csv',
          bytes: utf8.encode(content),
          mimeType: 'text/csv',
        );
  }

  Future<Uint8List> buildReport(ReportOptions options) async {
    final settings = await _ref.read(settingsRepositoryProvider).getSettings();
    return PdfReport(
      engine: AnalyticsEngine(
        meals: await _ref.read(mealRepositoryProvider).getMeals(),
        symptoms: await _ref.read(symptomRepositoryProvider).getEntries(),
        window: Duration(hours: settings.symptomWindowHours),
      ),
      profile: await _ref.read(profileRepositoryProvider).getProfile(),
      options: options,
      regular: await rootBundle.load('assets/fonts/Roboto-Regular.ttf'),
      bold: await rootBundle.load('assets/fonts/Roboto-Bold.ttf'),
    ).build();
  }

  Future<bool> saveReport(ReportOptions options) async =>
      _ref.read(fileExchangeProvider).save(
            name: 'reflux-diary-report-${_stamp()}.pdf',
            bytes: await buildReport(options),
            mimeType: 'application/pdf',
          );

  Future<bool> saveBackup() async => _ref.read(fileExchangeProvider).save(
        name: 'reflux-diary-zaloha-${_stamp()}.zip',
        bytes: await _ref.read(backupServiceProvider).create(),
        mimeType: 'application/zip',
      );

  Future<ParsedBackup?> pickBackup() async {
    final bytes = await _ref.read(fileExchangeProvider).pick(extensions: const ['zip']);
    return bytes == null ? null : _ref.read(backupServiceProvider).parse(bytes);
  }

  Future<void> restore(ParsedBackup backup, RestoreMode mode) =>
      _ref.read(backupServiceProvider).restore(backup, mode);
}
