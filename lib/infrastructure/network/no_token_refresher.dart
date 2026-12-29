import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Default [TokenRefresher]: the template has no auth backend, so a 401 is
/// returned to the caller as `NetworkFailure.unauthorized`.
///
/// An auth feature replaces this registration with its own refresher (for
/// example an adapter over `AuthService`).
@LazySingleton(as: TokenRefresher)
final class NoTokenRefresher implements TokenRefresher {
  /// Creates the refresher.
  const new();

  @override
  Future<Either<TokenRefreshFailure, AccessToken>> refresh() async =>
      left(const TokenRefreshFailure.unsupported());
}

/// Default [SessionExpiryListener]: nothing to sign out of. An auth feature
/// replaces it with one that signs the user out.
@LazySingleton(as: SessionExpiryListener)
final class NoSessionExpiryListener implements SessionExpiryListener {
  /// Creates the listener.
  const new();

  @override
  void sessionExpired() {}
}
