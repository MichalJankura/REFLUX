import '../../../data/database/app_database.dart';
import '../../../data/database/repository_support.dart';
import '../domain/recommendation_repository.dart';

class LocalRecommendationRepository implements RecommendationRepository {
  LocalRecommendationRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<Set<String>> watchDismissed() => _db
      .select(_db.dismissedRecommendations)
      .watch()
      .map((rows) => {for (final r in rows) r.key});

  @override
  Future<void> dismiss(String key) => guardStorage(
        () => _db.into(_db.dismissedRecommendations).insertOnConflictUpdate(
              DismissedRecommendationRow(key: key, dismissedAt: DateTime.now().toUtc()),
            ),
      );

  @override
  Future<void> restoreAll() =>
      guardStorage(() => _db.delete(_db.dismissedRecommendations).go());
}
