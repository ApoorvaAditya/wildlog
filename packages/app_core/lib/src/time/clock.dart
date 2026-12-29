/// The current time. Code that needs "now" takes a [Clock] instead of calling
/// `DateTime.now()`, so tests control time and no code reads the wall clock
/// behind their back.
abstract interface class Clock {
  /// The current moment.
  DateTime now();
}

/// The real [Clock]: the system's wall clock. The only place that reads it.
final class SystemClock implements Clock {
  /// Creates the clock.
  const new();

  @override
  DateTime now() => DateTime.now();
}
