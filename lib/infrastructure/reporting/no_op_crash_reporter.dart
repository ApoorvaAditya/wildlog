import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';

/// [CrashReporter] used when no crash-reporting backend is configured
/// (e.g. local development without `SENTRY_DSN`). Does nothing.
final class NoOpCrashReporter implements CrashReporter {
  /// Creates the reporter.
  const new();

  @override
  Future<void> recordError(
    Object error,
    StackTrace? stackTrace, {
    required String reason,
  }) async {}

  @override
  Future<void> addBreadcrumb(String message) async {}

  @override
  Future<void> setUserId(Option<String> userId) async {}
}
