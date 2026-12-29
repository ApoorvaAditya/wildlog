import 'package:fpdart/fpdart.dart';

/// Sends handled errors and context to a crash-reporting backend.
///
/// Uncaught errors are captured by the backend's own integrations; use this
/// for errors the app recovered from but that should still be investigated.
/// Most code should not call it directly: logging an error through
/// `AppLogger.error` forwards it here.
///
/// Implementations never throw.
abstract interface class CrashReporter {
  /// Reports [error] with its [stackTrace] and a human-readable [reason].
  Future<void> recordError(
    Object error,
    StackTrace? stackTrace, {
    required String reason,
  });

  /// Records a trail entry attached to subsequent reports.
  Future<void> addBreadcrumb(String message);

  /// Associates subsequent reports with [userId] (`None` on sign-out).
  /// Pass an opaque id, never personal data like an email address.
  Future<void> setUserId(Option<String> userId);
}
