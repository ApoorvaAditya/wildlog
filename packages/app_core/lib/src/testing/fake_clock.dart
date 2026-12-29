import 'package:app_core/src/id/unique_id.dart';
import 'package:app_core/src/random/random_source.dart';
import 'package:app_core/src/time/clock.dart';

/// A [Clock] that shows a time the test controls.
///
/// Import it through `package:app_core/testing.dart`.
final class FakeClock implements Clock {
  /// Starts at [start] (2025-01-01 UTC by default).
  new([DateTime? start]) : time = start ?? DateTime.utc(2025);

  /// The time shown; assign it to jump.
  DateTime time;

  @override
  DateTime now() => time;

  /// Moves time forward by [duration].
  void advance(Duration duration) => time = time.add(duration);
}

/// An [IdGenerator] whose ids count up: the first is `…0001`, the next
/// `…0002`, and so on.
final class SequentialIdGenerator implements IdGenerator {
  /// Starts counting at 1.
  new();

  int _count = 0;

  @override
  UniqueId next() {
    _count++;
    return UniqueId.fromBytes([
      ...List<int>.filled(14, 0),
      (_count >> 8) & 0xff,
      _count & 0xff,
    ]);
  }
}

/// A [RandomSource] that returns the same values on every run.
final class FixedRandomSource implements RandomSource {
  /// Cycles through [values] (each in `0..1`): `nextDouble` returns them,
  /// `nextInt(max)` scales them.
  new([List<double> values = const [0.5]])
    : _values = values.isEmpty ? const [0.5] : values;

  final List<double> _values;
  int _index = 0;

  @override
  double nextDouble() => _values[_index++ % _values.length];

  @override
  int nextInt(int max) => (nextDouble() * (max < 1 ? 1 : max)).floor();
}
