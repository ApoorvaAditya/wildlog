import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Default [AccessTokenProvider]: reads the token an auth feature stored
/// under [accessTokenKey] in [SecureStorage].
///
/// Replace it with an implementation that refreshes expired tokens once the
/// app has an auth feature.
@LazySingleton(as: AccessTokenProvider)
final class SecureStorageAccessTokenProvider implements AccessTokenProvider {
  /// Reads tokens from [_storage].
  new(this._storage);

  /// Secure-storage key holding the current access token.
  static const String accessTokenKey = 'auth/access_token';

  final SecureStorage _storage;

  /// A stored value that is not a valid token (empty, whitespace), or a
  /// keychain that cannot be read, is treated as signed out rather than sent.
  @override
  Future<Option<AccessToken>> accessToken() async =>
      (await _storage.read(accessTokenKey))
          .getOrElse((_) => const None())
          .flatMap((raw) => AccessToken.create(raw).toOption());
}
