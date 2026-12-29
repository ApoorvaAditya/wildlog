/// How serious a log entry is, from least to most.
enum LogLevel {
  /// Verbose diagnostics.
  debug,

  /// Expected, noteworthy events.
  info,

  /// Recovered from, but unexpected.
  warning,

  /// Needs investigating.
  error;

  /// Whether this level is at least as serious as [other].
  bool isAtLeast(LogLevel other) => index >= other.index;
}
