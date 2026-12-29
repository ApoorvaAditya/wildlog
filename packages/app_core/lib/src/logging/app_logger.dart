/// Logging contract used by every layer.
///
/// Consumers depend on this interface only, so the backing implementation
/// (console `logger`, Sentry, a file sink, ...) can be swapped in the DI setup
/// without touching any caller.
///
/// Every message and field passes through a `ScrubbingAppLogger` before it
/// reaches a sink, so personal data (emails, tokens, card numbers, ...) is
/// redacted. Still, prefer logging ids and states over user content.
abstract interface class AppLogger {
  /// Verbose diagnostic output; stripped from release logs by implementations.
  ///
  /// [fields] are structured key/value context (`{'requestId': id}`): prefer
  /// them to interpolating values into [message].
  void debug(String message, {Map<String, Object?> fields = const {}});

  /// Noteworthy but expected events.
  void info(String message, {Map<String, Object?> fields = const {}});

  /// Unexpected situations the app recovered from.
  void warning(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, Object?> fields = const {},
  });

  /// Failures that should be investigated.
  void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, Object?> fields = const {},
  });
}
