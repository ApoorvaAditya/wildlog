import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';

/// Adds `Authorization: Bearer <token>` when a token is available.
///
/// A request that already carries an `Authorization` header (a retry with a
/// renewed token) keeps it. A failure to read the token never blocks the
/// request: it is sent unauthenticated and the server's 401 surfaces as
/// `NetworkFailure.unauthorized`.
final class AuthInterceptor extends Interceptor {
  /// Reads tokens from [_tokens].
  new(this._tokens);

  final AccessTokenProvider _tokens;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.headers.containsKey('Authorization')) {
      handler.next(options);
      return;
    }
    try {
      (await _tokens.accessToken()).match(
        () {},
        (token) => options.headers['Authorization'] = 'Bearer ${token.value}',
      );
    } on Object {
      // Proceed without a token; see class docs.
    }
    handler.next(options);
  }
}
