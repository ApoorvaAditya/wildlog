import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:logger/logger.dart' as pkg;

/// [AppLogger] that writes to the console through the `logger` package.
///
/// What it writes follows the [LogPolicy]: nothing below the minimum level,
/// and either readable lines (development) or one JSON object per line
/// (staging and production) carrying the time, level, message, structured
/// fields, a per-launch session id and the error. Messages arrive already
/// scrubbed (see `ScrubbingAppLogger`).
final class ConsoleAppLogger implements AppLogger {
  /// Writes through [_logger], following [_policy]. Every JSON line carries
  /// [_session] and a timestamp from [_clock].
  new(this._logger, this._policy, this._clock, this._session);

  final pkg.Logger _logger;
  final LogPolicy _policy;
  final Clock _clock;
  final UniqueId _session;

  void _write(
    LogLevel level,
    String message,
    Map<String, Object?> fields, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (!level.isAtLeast(_policy.minimumLevel)) return;
    final target = _levelOf(level);
    switch (_policy.format) {
      case LogFormat.readable:
        _logger.log(
          target,
          fields.isEmpty ? message : '$message $fields',
          error: error,
          stackTrace: stackTrace,
        );
      case LogFormat.json:
        _logger.log(
          target,
          jsonEncode({
            'time': _clock.now().toUtc().toIso8601String(),
            'level': level.name,
            'message': message,
            'session': _session.value,
            if (fields.isNotEmpty) 'fields': fields,
            if (error != null) 'error': '$error',
            if (stackTrace != null) 'stackTrace': '$stackTrace',
          }, toEncodable: (object) => '$object'),
        );
    }
  }

  static pkg.Level _levelOf(LogLevel level) => switch (level) {
    LogLevel.debug => pkg.Level.debug,
    LogLevel.info => pkg.Level.info,
    LogLevel.warning => pkg.Level.warning,
    LogLevel.error => pkg.Level.error,
  };

  @override
  void debug(String message, {Map<String, Object?> fields = const {}}) =>
      _write(LogLevel.debug, message, fields);

  @override
  void info(String message, {Map<String, Object?> fields = const {}}) =>
      _write(LogLevel.info, message, fields);

  @override
  void warning(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, Object?> fields = const {},
  }) => _write(
    LogLevel.warning,
    message,
    fields,
    error: error,
    stackTrace: stackTrace,
  );

  @override
  void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, Object?> fields = const {},
  }) => _write(
    LogLevel.error,
    message,
    fields,
    error: error,
    stackTrace: stackTrace,
  );
}

/// Prints a message exactly as given: the JSON line is already complete.
final class JsonLinePrinter extends pkg.LogPrinter {
  @override
  List<String> log(pkg.LogEvent event) => ['${event.message}'];
}
