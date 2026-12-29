import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'lock_policy.freezed.dart';

/// When the app locks again: after it was in the background for at least
/// [gracePeriod], 0 seconds to 1 hour. Zero locks on every return to the
/// app; a short grace period avoids prompting when the user only glanced at
/// another app.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class LockPolicy with _$LockPolicy {
  const new _();

  const factory _internal(Duration gracePeriod) = _LockPolicy;

  /// Lock after 30 seconds in the background.
  static const LockPolicy standard = LockPolicy._internal(
    Duration(seconds: 30),
  );

  /// Validates [gracePeriod] (0 to 1 hour).
  static Either<ValueFailure<Duration>, LockPolicy> create(
    Duration gracePeriod,
  ) {
    const max = Duration(hours: 1);
    if (gracePeriod.isNegative) {
      return left(
        ValueFailure.belowMinimum(failedValue: gracePeriod, min: Duration.zero),
      );
    }
    return gracePeriod > max
        ? left(ValueFailure.aboveMaximum(failedValue: gracePeriod, max: max))
        : right(LockPolicy._internal(gracePeriod));
  }
}
