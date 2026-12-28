import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../core/services/photo_storage.dart';
import '../core/utils/formatters.dart';
import '../data/database/app_database.dart';
import '../features/export/presentation/export_controller.dart';
import 'app.dart';
import 'app_providers.dart';

/// Prepares storage and reference data, then shows the app.
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(() async* {
    yield const LicenseEntryWithLineBreaks(
      ['Roboto (PDF report)'],
      'Copyright Google LLC. Licensed under the Apache License, Version 2.0.',
    );
    yield LicenseEntryWithLineBreaks(
      ['AIY Vision Classifier Food V1'],
      await rootBundle.loadString('assets/ml/food_classifier_v1/LICENSE.txt'),
    );
  });
  runApp(const _Launcher());
}

/// [overrides] lets tests replace platform services.
Future<ProviderContainer> createAppContainer(
  Directory root, {
  List<Override> overrides = const [],
}) async {
  await initializeDateFormatting(Fmt.locale);
  Intl.defaultLocale = Fmt.locale;
  await root.create(recursive: true);
  final container = ProviderContainer(
    overrides: [
      databaseProvider.overrideWith((ref) {
        final db = AppDatabase.file(File(p.join(root.path, 'reflux_diary.sqlite')));
        ref.onDispose(db.close);
        return db;
      }),
      photoStorageProvider
          .overrideWithValue(LocalPhotoStorage(Directory(p.join(root.path, 'photos')))),
      ...overrides,
    ],
  );
  try {
    await container.read(seedLoaderProvider).ensureLoaded();
    // Deleting a record keeps its photo for the session, so undo can work.
    await container.read(backupServiceProvider).deleteOrphanPhotos();
    // Known before the first frame so theme and start screen do not flicker.
    container.listen(settingsProvider, (_, _) {});
    await container.read(settingsProvider.future);
    return container;
  } catch (_) {
    container.dispose();
    rethrow;
  }
}

/// Splash while the database opens, with a readable error if it cannot.
class _Launcher extends StatefulWidget {
  const _Launcher();

  @override
  State<_Launcher> createState() => _LauncherState();
}

class _LauncherState extends State<_Launcher> {
  late Future<ProviderContainer> _future = _start();

  Future<ProviderContainer> _start() async =>
      createAppContainer(await getApplicationSupportDirectory());

  @override
  Widget build(BuildContext context) => FutureBuilder(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.data case final container?) {
            return UncontrolledProviderScope(container: container, child: const RefluxDiaryApp());
          }
          return StartupScreen(
            failed: snapshot.hasError,
            onRetry: () => setState(() => _future = _start()),
          );
        },
      );
}

/// Shown only during start, before themes and settings are available.
class StartupScreen extends StatelessWidget {
  const StartupScreen({required this.failed, required this.onRetry, super.key});

  final bool failed;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => startupShell(failed: failed, onRetry: onRetry);
}
