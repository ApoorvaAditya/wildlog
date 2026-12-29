import 'package:app_auth/src/auth_types.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

/// Who is using the app. Exhaustive, so the UI must handle every case.
@freezed
sealed class AuthState with _$AuthState {
  /// Nobody is signed in.
  const factory signedOut() = AuthSignedOut;

  /// [user] is signed in.
  const factory signedIn(AuthUser user) = AuthSignedIn;

  /// [user] followed a password-reset link and may now choose a new
  /// password (`AuthService.updatePassword`).
  const factory recoveringPassword(AuthUser user) = AuthRecoveringPassword;
}
