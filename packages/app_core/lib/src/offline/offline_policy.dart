import 'package:app_core/src/errors/value_failure.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'offline_policy.freezed.dart';

/// How old a saved copy may be and still be shown when the network fails:
/// 1 minute to 365 days. Older copies are treated as missing, so the user is
/// never shown data that is probably wrong.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class OfflinePolicy with _$OfflinePolicy {
  const new _();

  const factory _internal(Duration maxAge) = _OfflinePolicy;

  /// Saved copies may be shown for up to 7 days.
  static const OfflinePolicy standard = OfflinePolicy._internal(
    Duration(days: 7),
  );

  /// Validates [maxAge] (1 minute to 365 days).
  static Either<ValueFailure<Duration>, OfflinePolicy> create(Duration maxAge) {
    const min = Duration(minutes: 1);
    const max = Duration(days: 365);
    if (maxAge < min) {
      return left(ValueFailure.belowMinimum(failedValue: maxAge, min: min));
    }
    return maxAge > max
        ? left(ValueFailure.aboveMaximum(failedValue: maxAge, max: max))
        : right(OfflinePolicy._internal(maxAge));
  }
}
