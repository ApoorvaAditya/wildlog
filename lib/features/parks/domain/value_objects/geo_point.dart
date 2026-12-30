import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'geo_point.freezed.dart';

/// Always-valid point on Earth in degrees: latitude in -90..90, longitude in
/// -180..180, both finite.
@Freezed(copyWith: false)
abstract class GeoPoint with _$GeoPoint {
  const new _();

  const factory _internal({
    required double latitude,
    required double longitude,
  }) = _GeoPoint;

  /// Validates [latitude] and [longitude].
  static Either<ValueFailure<double>, GeoPoint> create({
    required double latitude,
    required double longitude,
  }) => _inRange(latitude, 90).flatMap(
    (lat) => _inRange(
      longitude,
      180,
    ).map((lng) => GeoPoint._internal(latitude: lat, longitude: lng)),
  );

  static Either<ValueFailure<double>, double> _inRange(
    double value,
    double limit,
  ) {
    if (!value.isFinite) {
      return left(ValueFailure.invalidFormat(failedValue: value));
    }
    if (value < -limit) {
      return left(ValueFailure.belowMinimum(failedValue: value, min: -limit));
    }
    if (value > limit) {
      return left(ValueFailure.aboveMaximum(failedValue: value, max: limit));
    }
    return right(value);
  }
}
