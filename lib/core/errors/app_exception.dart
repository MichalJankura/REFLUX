/// Error with a message that is safe to show to the user.
///
/// The message must never contain diary content; [cause] is kept for debugging
/// only and is not logged.
class AppException implements Exception {
  const AppException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() => 'AppException: $message';
}

class ValidationException extends AppException {
  const ValidationException(super.message);
}

class StorageException extends AppException {
  const StorageException(super.message, {super.cause});
}

class BackupException extends AppException {
  const BackupException(super.message, {super.cause});
}

/// Text to show for any thrown object.
String userMessageFor(Object error) => error is AppException
    ? error.message
    : 'Niečo sa nepodarilo. Skús to, prosím, znova.';
