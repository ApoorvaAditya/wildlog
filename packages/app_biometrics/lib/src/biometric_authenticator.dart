import 'package:app_biometrics/src/biometric_types.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:local_auth/local_auth.dart';
import 'package:meta/meta.dart';

/// Asks the system to authenticate the user. Never throws.
abstract interface class BiometricAuthenticator {
  /// Whether authentication can be attempted on this device.
  Future<BiometricAvailability> availability();

  /// Shows the system prompt with [reason].
  @useResult
  Future<Either<AuthFailure, Unit>> authenticate(AuthReason reason);
}

/// [BiometricAuthenticator] backed by `local_auth`. Biometrics first, with
/// the device passcode as the fallback.
@LazySingleton(as: BiometricAuthenticator)
final class LocalAuthAuthenticator implements BiometricAuthenticator {
  /// Creates the authenticator.
  new() : _auth = LocalAuthentication();

  final LocalAuthentication _auth;

  @override
  Future<BiometricAvailability> availability() async {
    try {
      return await _auth.isDeviceSupported()
          ? BiometricAvailability.available
          : BiometricAvailability.unavailable;
    } on Object {
      return BiometricAvailability.unavailable;
    }
  }

  @override
  Future<Either<AuthFailure, Unit>> authenticate(AuthReason reason) async {
    try {
      final passed = await _auth.authenticate(localizedReason: reason.value);
      return passed ? right(unit) : left(const AuthFailure.rejected());
    } on LocalAuthException catch (e) {
      return left(_failureOf(e.code));
    } on Object {
      return left(const AuthFailure.failed());
    }
  }

  static AuthFailure _failureOf(LocalAuthExceptionCode code) => switch (code) {
    LocalAuthExceptionCode.userCanceled ||
    LocalAuthExceptionCode.userRequestedFallback ||
    LocalAuthExceptionCode.systemCanceled ||
    LocalAuthExceptionCode.timeout => const AuthFailure.cancelled(),
    LocalAuthExceptionCode.temporaryLockout ||
    LocalAuthExceptionCode.biometricLockout => const AuthFailure.lockedOut(),
    LocalAuthExceptionCode.noCredentialsSet ||
    LocalAuthExceptionCode.noBiometricsEnrolled ||
    LocalAuthExceptionCode.noBiometricHardware ||
    LocalAuthExceptionCode.biometricHardwareTemporarilyUnavailable ||
    LocalAuthExceptionCode.uiUnavailable => const AuthFailure.notAvailable(),
    LocalAuthExceptionCode.authInProgress ||
    LocalAuthExceptionCode.deviceError ||
    LocalAuthExceptionCode.unknownError => const AuthFailure.failed(),
  };
}
