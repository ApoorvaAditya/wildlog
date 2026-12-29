import 'package:app_core/src/network/access_token.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'token_refresher.freezed.dart';

/// Why an access token could not be renewed.
@freezed
sealed class TokenRefreshFailure with _$TokenRefreshFailure {
  /// This app has no way to renew a token (no auth feature, or a backend
  /// without refresh tokens). The original 401 stands.
  const factory unsupported() = TokenRefreshUnsupported;

  /// The server refused: the session is over and the user must sign in again.
  const factory rejected() = TokenRefreshRejected;

  /// It could not be tried right now (offline, server trouble). The session
  /// may still be good, so the user is not signed out.
  const factory unavailable() = TokenRefreshUnavailable;
}

/// Renews the access token once the server has rejected it (HTTP 401).
///
/// The API client calls it, at most once at a time however many requests fail
/// together, and retries the failed request with the token it returns. An
/// auth feature provides the real implementation (an adapter for Supabase,
/// Firebase, your own server); the template registers one that cannot refresh.
abstract interface class TokenRefresher {
  /// Obtains a new access token.
  @useResult
  Future<Either<TokenRefreshFailure, AccessToken>> refresh();
}

/// Told when the session cannot be saved by a refresh, so the app can sign the
/// user out and show the sign-in screen.
abstract interface class SessionExpiryListener {
  /// The server rejected the refresh: the user must sign in again.
  void sessionExpired();
}
