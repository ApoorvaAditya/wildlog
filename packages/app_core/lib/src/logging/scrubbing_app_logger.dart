import 'package:app_core/src/logging/app_logger.dart';
import 'package:app_core/src/logging/pii_scrubber.dart';

/// An error whose text has been scrubbed of personal data. Stands in for the
/// original error once it has passed through a [ScrubbingAppLogger], so the
/// type name survives but a URL or message containing an email or token does
/// not.
final class ScrubbedError implements Exception {
  /// Creates the error from the original [type] name and scrubbed [message].
  const new({required this.type, required this.message});

  /// The runtime type of the original error.
  final String type;

  /// The scrubbed text of the original error.
  final String message;

  @override
  String toString() => '$type: $message';
}

/// [AppLogger] decorator that redacts personal data from the message, the
/// fields and the error before anything reaches the wrapped logger (and so
/// the console and the crash reporter).
///
/// Put it outermost, so no sink ever sees the raw values.
final class ScrubbingAppLogger implements AppLogger {
  /// Scrubs with [_scrubber] and writes to [_inner].
  const new(this._inner, [this._scrubber = const PiiScrubber()]);

  final AppLogger _inner;
  final PiiScrubber _scrubber;

  ScrubbedError? _scrub(Object? error) => error == null
      ? null
      : ScrubbedError(
          type: '${error.runtimeType}',
          message: _scrubber.text('$error'),
        );

  @override
  void debug(String message, {Map<String, Object?> fields = const {}}) =>
      _inner.debug(_scrubber.text(message), fields: _scrubber.fields(fields));

  @override
  void info(String message, {Map<String, Object?> fields = const {}}) =>
      _inner.info(_scrubber.text(message), fields: _scrubber.fields(fields));

  @override
  void warning(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, Object?> fields = const {},
  }) => _inner.warning(
    _scrubber.text(message),
    error: _scrub(error),
    stackTrace: stackTrace,
    fields: _scrubber.fields(fields),
  );

  @override
  void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, Object?> fields = const {},
  }) => _inner.error(
    _scrubber.text(message),
    error: _scrub(error),
    stackTrace: stackTrace,
    fields: _scrubber.fields(fields),
  );
}
