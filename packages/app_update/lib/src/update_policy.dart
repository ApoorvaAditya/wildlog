import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_policy.freezed.dart';

/// When the app prompts for an update.
///
/// - [snooze]: how long a dismissed prompt stays quiet, between 1 and 365
///   days, so the app cannot be configured to nag on every launch.
/// - [minimumVersion]: installed versions below it are *required* to
///   update (the prompt cannot be dismissed). Without one, no update is ever
///   forced by this policy (the store listing may still mark one critical).
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class UpdatePolicy with _$UpdatePolicy {
  const new _();

  const factory _internal(Duration snooze, Option<AppVersion> minimumVersion) =
      _UpdatePolicy;

  /// Snooze for 3 days, nothing forced.
  static const UpdatePolicy standard = UpdatePolicy._internal(
    Duration(days: 3),
    None(),
  );

  /// Validates [snooze] (1 to 365 whole days).
  static Either<ValueFailure<Duration>, UpdatePolicy> create({
    Duration snooze = const Duration(days: 3),
    Option<AppVersion> minimumVersion = const None(),
  }) {
    const min = Duration(days: 1);
    const max = Duration(days: 365);
    if (snooze < min) {
      return left(ValueFailure.belowMinimum(failedValue: snooze, min: min));
    }
    if (snooze > max) {
      return left(ValueFailure.aboveMaximum(failedValue: snooze, max: max));
    }
    return right(UpdatePolicy._internal(snooze, minimumVersion));
  }
}
