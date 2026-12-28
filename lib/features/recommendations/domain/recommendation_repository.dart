/// Remembers which recommendations the user has hidden.
abstract class RecommendationRepository {
  Stream<Set<String>> watchDismissed();
  Future<void> dismiss(String key);
  Future<void> restoreAll();
}
