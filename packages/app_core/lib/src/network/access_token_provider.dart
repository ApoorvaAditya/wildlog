import 'package:app_core/src/network/access_token.dart';
import 'package:fpdart/fpdart.dart';

/// Supplies the bearer token attached to API requests.
///
/// The template's default reads it from secure storage. An auth feature
/// provides its own implementation (e.g. one that refreshes expired tokens)
/// and registers it instead.
abstract interface class AccessTokenProvider {
  /// The current access token, or `None` when signed out.
  Future<Option<AccessToken>> accessToken();
}
