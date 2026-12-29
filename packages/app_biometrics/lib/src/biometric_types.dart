import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'biometric_types.freezed.dart';

/// Why the app asks the user to authenticate, shown in the system prompt
/// ("Unlock Template"): trimmed, 1 to 150 characters, localized by the
/// caller. The platforms refuse an empty reason.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class AuthReason with _$AuthReason {
  const new _();

  const factory _internal(String value) = _AuthReason;

  /// Longest allowed reason.
  static const int maxLength = 150;

  /// Trims and validates [input].
  static Either<ValueFailure<String>, AuthReason> create(String input) {
    final trimmed = input.trim();
    return switch (trimmed.length) {
      0 => left(ValueFailure.invalidFormat(failedValue: input)),
      > maxLength => left(
        ValueFailure.aboveMaximum(failedValue: input, max: '$maxLength'),
      ),
      _ => right(AuthReason._internal(trimmed)),
    };
  }
}

/// Whether this device can authenticate the user at all.
enum BiometricAvailability {
  /// A biometric or the device passcode can be used.
  available,

  /// No secure authentication on this device (no passcode, no hardware, or a
  /// platform without it).
  unavailable,
}

/// Why authentication did not succeed.
@freezed
sealed class AuthFailure with _$AuthFailure {
  /// The user closed the prompt or pressed cancel.
  const factory cancelled() = AuthCancelled;

  /// The user did not pass (wrong biometric, wrong passcode).
  const factory rejected() = AuthRejected;

  /// Too many attempts: the system blocks authentication for a while.
  const factory lockedOut() = AuthLockedOut;

  /// Authentication is not possible here (no passcode set, nothing enrolled,
  /// no hardware, no UI to show the prompt).
  const factory notAvailable() = AuthNotAvailable;

  /// Anything else (a platform error, storage failure).
  const factory failed() = AuthFailed;
}
