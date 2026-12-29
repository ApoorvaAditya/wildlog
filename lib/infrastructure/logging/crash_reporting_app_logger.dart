import 'dart:async';

import 'package:app_core/app_core.dart';

/// [AppLogger] decorator that also feeds a [CrashReporter]:
/// warnings become breadcrumbs, errors become reports.
///
/// Wrap it in a `ScrubbingAppLogger`, so the reporter never receives raw
/// personal data. It is not gated by the log policy: errors reach the
/// reporter in every environment.
final class CrashReportingAppLogger implements AppLogger {
  /// Writes to [_inner] and reports through [_reporter].
  new(this._inner, this._reporter);

  final AppLogger _inner;
  final CrashReporter _reporter;

  @override
  void debug(String message, {Map<String, Object?> fields = const {}}) =>
      _inner.debug(message, fields: fields);

  @override
  void info(String message, {Map<String, Object?> fields = const {}}) =>
      _inner.info(message, fields: fields);

  @override
  void warning(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, Object?> fields = const {},
  }) {
    _inner.warning(
      message,
      error: error,
      stackTrace: stackTrace,
      fields: fields,
    );
    unawaited(_reporter.addBreadcrumb(message));
  }

  @override
  void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, Object?> fields = const {},
  }) {
    _inner.error(message, error: error, stackTrace: stackTrace, fields: fields);
    unawaited(
      _reporter.recordError(
        error ?? LoggedError(message),
        stackTrace ?? StackTrace.current,
        reason: message,
      ),
    );
  }
}

/// Stand-in exception for errors logged without an exception object.
final class LoggedError implements Exception {
  /// Creates the error with the logged [message].
  const new(this.message);

  /// The logged message.
  final String message;

  @override
  String toString() => 'LoggedError: $message';
}
