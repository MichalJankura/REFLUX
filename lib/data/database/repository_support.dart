import 'dart:async';

import 'package:drift/drift.dart';

import '../../core/errors/app_exception.dart';
import 'app_database.dart';

/// Runs a write and converts low-level failures into a user-readable error.
Future<T> guardStorage<T>(Future<T> Function() action) async {
  try {
    return await action();
  } on AppException {
    rethrow;
  } catch (e) {
    throw StorageException('Údaje sa nepodarilo uložiť. Skús to, prosím, znova.', cause: e);
  }
}

/// Writes every column of [row], including nulls.
///
/// Drift treats null fields of a data class as "absent" in inserts, so an
/// upsert would silently keep the old value when a field is cleared.
class FullRow<T> implements Insertable<T> {
  const FullRow(this.row);

  final Insertable<T> row;

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) => row.toColumns(false);
}

extension WatchX on AppDatabase {
  /// Re-runs [fetch] whenever one of [tables] changes.
  ///
  /// Used for aggregates spanning a parent and its child table. Subscribes
  /// before the first fetch so no update can be missed, and collapses bursts
  /// of updates into one reload.
  Stream<T> watchTables<T>(List<TableInfo> tables, Future<T> Function() fetch) {
    late final StreamController<T> controller;
    StreamSubscription<void>? subscription;
    var running = false;
    var dirty = false;

    Future<void> reload() async {
      if (running) {
        dirty = true;
        return;
      }
      running = true;
      do {
        dirty = false;
        try {
          final value = await fetch();
          if (!controller.isClosed) controller.add(value);
        } catch (e, s) {
          if (!controller.isClosed) controller.addError(e, s);
        }
      } while (dirty && !controller.isClosed);
      running = false;
    }

    controller = StreamController<T>(
      onListen: () {
        subscription =
            tableUpdates(TableUpdateQuery.onAllTables(tables)).listen((_) => reload());
        reload();
      },
      onCancel: () async {
        await subscription?.cancel();
        await controller.close();
      },
    );
    return controller.stream;
  }
}
