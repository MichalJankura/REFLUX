/// Identity of the person using the app.
///
/// The demo has exactly one local user. A Supabase Auth implementation can
/// replace [LocalAuth] without touching features.
abstract class AuthService {
  String get currentUserId;
  bool get isSignedIn;
}

class LocalAuth implements AuthService {
  const LocalAuth();

  /// Fixed id; becomes the remote user id when an account is linked.
  static const localUserId = '00000000-0000-4000-8000-000000000001';

  @override
  String get currentUserId => localUserId;

  @override
  bool get isSignedIn => true;
}
