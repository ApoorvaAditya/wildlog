import 'dart:async';

import 'package:app_auth/src/auth_service.dart';
import 'package:app_auth/src/auth_state.dart';
import 'package:app_auth/src/auth_types.dart';
import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';

/// Shows an [AuthService]'s state to the router and the per-user cleanup as a
/// [SessionStatus]. Register it in place of the template's `NoSessionStatus`.
///
/// A user who followed a password-reset link (`AuthState.recoveringPassword`)
/// holds a session, so they count as signed in; the app decides which screen
/// that session may reach.
final class AuthSessionStatus implements SessionStatus {
  /// Reflects [_auth].
  const new(this._auth);

  final AuthService _auth;

  @override
  SessionState get state => _map(_auth.state);

  @override
  Stream<SessionState> get changes => _auth.states.map(_map);

  static SessionState _map(AuthState state) => switch (state) {
    AuthSignedOut() => const SessionState.signedOut(),
    AuthSignedIn(:final user) || AuthRecoveringPassword(:final user) =>
      // The same rule as `UserId`, so this never falls back in practice.
      SessionUserId.create(user.id.value)
          .toOption()
          .match(() => const SessionState.signedOut(), SessionState.signedIn),
  };
}

/// Renews the access token through an [AuthService], for the API client's
/// 401 handling. Register it as the `TokenRefresher` in place of the
/// template's `NoTokenRefresher`.
final class AuthServiceTokenRefresher implements TokenRefresher {
  /// Refreshes through [_auth].
  const new(this._auth);

  final AuthService _auth;

  @override
  Future<Either<TokenRefreshFailure, AccessToken>> refresh() async =>
      switch (await _auth.refreshSession()) {
        Left(value: final failure) => left(switch (failure) {
          // The refresh token is gone or was refused: the session is over.
          AuthNotSignedIn() ||
          AuthInvalidCredentials() => const TokenRefreshFailure.rejected(),
          // Anything else may pass: try again on the next 401.
          AuthEmailNotConfirmed() ||
          AuthEmailAlreadyRegistered() ||
          AuthWeakPassword() ||
          AuthRateLimited() ||
          AuthUnavailable() ||
          AuthCancelled() ||
          AuthFailed() => const TokenRefreshFailure.unavailable(),
        }),
        Right() => (await _auth.accessToken()).toEither(
          // Refreshed, yet there is no token: nothing left to retry with.
          () => const TokenRefreshFailure.rejected(),
        ),
      };
}

/// Signs the user out when the server says the session cannot be renewed.
/// Register it as the `SessionExpiryListener` in place of the template's
/// `NoSessionExpiryListener`.
final class SignOutSessionExpiryListener implements SessionExpiryListener {
  /// Signs out through [_auth].
  const new(this._auth);

  final AuthService _auth;

  @override
  void sessionExpired() {
    // Signing out succeeds locally even when the backend is unreachable, and
    // there is nobody to tell about a failure here.
    unawaited(_auth.signOut().then((_) {}));
  }
}
