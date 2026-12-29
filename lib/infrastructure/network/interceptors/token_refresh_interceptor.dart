import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

/// Marks a request that must never trigger a token refresh (set it on the
/// call that itself renews the token, if that call goes through this `Dio`).
const String skipTokenRefreshKey = 'skipTokenRefresh';

/// Marks a request that was already retried with a new token, so a second 401
/// is returned as it is instead of looping.
const String tokenRefreshRetriedKey = 'tokenRefreshRetried';

/// Renews the access token when the server answers 401, then retries the
/// request once with the new token.
///
/// - Several requests that fail together share **one** refresh.
/// - A request that carried an older token than the latest renewal is simply
///   retried with the latest one (no second refresh).
/// - A request without a token, one marked [skipTokenRefreshKey], and one that
///   was already retried pass through unchanged.
/// - When the refresh is rejected, [SessionExpiryListener.sessionExpired] is
///   told and the original 401 is returned (it becomes
///   `NetworkFailure.unauthorized`). When it is unsupported or temporarily
///   unavailable, the 401 is returned and the user stays signed in.
final class TokenRefreshInterceptor extends Interceptor {
  /// Renews with [_refresher] and retries through [_dio].
  new(this._dio, this._refresher, this._expiry);

  final Dio _dio;
  final TokenRefresher _refresher;
  final SessionExpiryListener _expiry;

  Future<Either<TokenRefreshFailure, AccessToken>>? _inFlight;
  Option<AccessToken> _latest = const None();

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;
    final sentToken = _bearerOf(request);
    if (err.response?.statusCode != 401 ||
        sentToken.isNone() ||
        request.extra[skipTokenRefreshKey] == true ||
        request.extra[tokenRefreshRetriedKey] == true) {
      handler.next(err);
      return;
    }

    // Someone already renewed since this request was sent: retry with that.
    final renewed = switch ((_latest, sentToken)) {
      (Some(value: final latest), Some(value: final sent))
          when latest.value != sent =>
        right<TokenRefreshFailure, AccessToken>(latest),
      _ => await _refreshShared(),
    };

    switch (renewed) {
      case Left(value: TokenRefreshRejected()):
        _expiry.sessionExpired();
        handler.next(err);
      case Left():
        handler.next(err);
      case Right(value: final token):
        await _retry(request, token, err, handler);
    }
  }

  Future<Either<TokenRefreshFailure, AccessToken>> _refreshShared() {
    final running = _inFlight;
    if (running != null) return running;
    final started = _refresher.refresh().then((result) {
      if (result case Right(value: final token)) _latest = Some(token);
      return result;
    });
    _inFlight = started;
    return started.whenComplete(() => _inFlight = null);
  }

  Future<void> _retry(
    RequestOptions request,
    AccessToken token,
    DioException original,
    ErrorInterceptorHandler handler,
  ) async {
    final retry = request.copyWith(
      headers: {...request.headers, 'Authorization': 'Bearer ${token.value}'},
      extra: {...request.extra, tokenRefreshRetriedKey: true},
    );
    try {
      handler.resolve(await _dio.fetch<dynamic>(retry));
    } on DioException catch (error) {
      handler.next(error);
    }
  }

  static Option<String> _bearerOf(RequestOptions request) {
    final header = request.headers['Authorization'];
    return switch (header) {
      final String value when value.startsWith('Bearer ') => Some(
        value.substring('Bearer '.length),
      ),
      _ => const None(),
    };
  }
}
