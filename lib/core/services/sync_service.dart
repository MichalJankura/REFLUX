enum SyncStatus { disabled, idle, syncing, failed }

/// Boundary for future cloud sync.
///
/// Records carry UUIDs, `updated_at` and `deleted_at`, which is enough for a
/// last-write-wins merge. See docs/ARCHITECTURE.md.
abstract class SyncService {
  SyncStatus get status;
  Future<void> syncNow();
}

/// The app is local-only for now: nothing ever leaves the device.
class DisabledSyncService implements SyncService {
  const DisabledSyncService();

  @override
  SyncStatus get status => SyncStatus.disabled;

  @override
  Future<void> syncNow() async {}
}
