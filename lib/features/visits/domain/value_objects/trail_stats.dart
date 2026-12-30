import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'trail_stats.freezed.dart';

/// Always-valid numbers of a recorded hike, as read from an AllTrails GPX
/// file: distance and elevation gain in meters, and how long it took. None
/// is negative or not a number.
@Freezed(copyWith: false)
abstract class TrailStats with _$TrailStats {
  const new _();

  const factory _internal({
    required double distanceMeters,
    required double elevationGainMeters,
    required Duration duration,
  }) = _TrailStats;

  /// Validates every number.
  static Either<ValueFailure<double>, TrailStats> create({
    required double distanceMeters,
    required double elevationGainMeters,
    required Duration duration,
  }) => _nonNegative(distanceMeters).flatMap(
    (distance) => _nonNegative(elevationGainMeters).flatMap(
      (gain) => _nonNegative(duration.inMicroseconds.toDouble()).map(
        (_) => TrailStats._internal(
          distanceMeters: distance,
          elevationGainMeters: gain,
          duration: duration,
        ),
      ),
    ),
  );

  static Either<ValueFailure<double>, double> _nonNegative(double value) {
    if (!value.isFinite) {
      return left(ValueFailure.invalidFormat(failedValue: value));
    }
    if (value < 0) {
      return left(ValueFailure.belowMinimum(failedValue: value, min: 0));
    }
    return right(value);
  }
}
