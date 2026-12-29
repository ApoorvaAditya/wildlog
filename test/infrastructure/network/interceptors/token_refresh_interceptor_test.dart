import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:template/infrastructure/network/interceptors/token_refresh_interceptor.dart';
import 'package:template/infrastructure/network/no_token_refresher.dart';

AccessToken token(String value) =>
    AccessToken.create(value).getOrElse((f) => fail('$f'));

/// Answers 401 to a request that carries the `old` token, 200 otherwise.
/// Requests to a path in [gates] wait until their gate completes first.
final class _Adapter implements HttpClientAdapter {
  final requests = <RequestOptions>[];
  final gates = <String, Completer<void>>{};
  int Function(RequestOptions)? statusFor;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    await gates[options.path]?.future;
    final status =
        statusFor?.call(options) ??
        (options.headers['Authorization'] == 'Bearer old' ? 401 : 200);
    return ResponseBody.fromString(
      jsonEncode(<String, Object>{'status': status}),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

final class _Refresher implements TokenRefresher {
  Either<TokenRefreshFailure, AccessToken> result = right(token('new'));
  Completer<void>? hold;
  int calls = 0;

  @override
  Future<Either<TokenRefreshFailure, AccessToken>> refresh() async {
    calls++;
    await hold?.future;
    return result;
  }
}

final class _Expiry implements SessionExpiryListener {
  int expired = 0;

  @override
  void sessionExpired() => expired++;
}

void main() {
  late _Adapter adapter;
  late _Refresher refresher;
  late _Expiry expiry;
  late Dio dio;

  setUp(() {
    adapter = _Adapter();
    refresher = _Refresher();
    expiry = _Expiry();
    dio = Dio(BaseOptions(baseUrl: 'https://api.example.com/'))
      ..httpClientAdapter = adapter;
    dio.interceptors.add(TokenRefreshInterceptor(dio, refresher, expiry));
  });

  Future<Response<dynamic>> get(
    String path, {
    String? bearer = 'old',
    Map<String, dynamic>? extra,
  }) => dio.get<dynamic>(
    path,
    options: Options(
      headers: {if (bearer != null) 'Authorization': 'Bearer $bearer'},
      extra: extra,
    ),
  );

  test('a 401 is renewed and retried once with the new token', () async {
    final response = await get('a');
    expect(response.statusCode, 200);
    expect(refresher.calls, 1);
    expect(adapter.requests.map((r) => r.headers['Authorization']), [
      'Bearer old',
      'Bearer new',
    ]);
    expect(expiry.expired, 0);
  });

  test('requests that fail together share one refresh', () async {
    refresher.hold = Completer<void>();
    final a = get('a');
    final b = get('b');
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);
    refresher.hold!.complete();
    final responses = await Future.wait([a, b]);
    expect(responses.map((r) => r.statusCode), [200, 200]);
    expect(refresher.calls, 1);
  });

  test('a late 401 for an older token retries without refreshing', () async {
    adapter.gates['slow'] = Completer<void>();
    final slow = get('slow');
    await Future<void>.delayed(Duration.zero);
    await get('fast'); // refreshes
    expect(refresher.calls, 1);
    adapter.gates['slow']!.complete();
    final response = await slow;
    expect(response.statusCode, 200);
    expect(refresher.calls, 1, reason: 'the second 401 reused the new token');
    expect(adapter.requests.last.headers['Authorization'], 'Bearer new');
  });

  test('a 401 after the retry is returned, not looped', () async {
    adapter.statusFor = (_) => 401;
    await expectLater(
      get('a'),
      throwsA(
        isA<DioException>().having(
          (e) => e.response?.statusCode,
          'status',
          401,
        ),
      ),
    );
    expect(refresher.calls, 1);
    expect(adapter.requests, hasLength(2));
  });

  test('a request without a token is not refreshed', () async {
    adapter.statusFor = (_) => 401;
    await expectLater(get('a', bearer: null), throwsA(isA<DioException>()));
    expect(refresher.calls, 0);
  });

  test('a request marked to skip is not refreshed', () async {
    await expectLater(
      get('a', extra: {skipTokenRefreshKey: true}),
      throwsA(isA<DioException>()),
    );
    expect(refresher.calls, 0);
  });

  test('other errors pass through untouched', () async {
    adapter.statusFor = (_) => 500;
    await expectLater(get('a'), throwsA(isA<DioException>()));
    expect(refresher.calls, 0);
  });

  test('a rejected refresh tells the app the session is over', () async {
    refresher.result = left(const TokenRefreshFailure.rejected());
    await expectLater(
      get('a'),
      throwsA(
        isA<DioException>().having(
          (e) => e.response?.statusCode,
          'status',
          401,
        ),
      ),
    );
    expect(expiry.expired, 1);
    expect(adapter.requests, hasLength(1), reason: 'no retry');
  });

  test(
    'an unsupported or unavailable refresh keeps the user signed in',
    () async {
      for (final failure in [
        const TokenRefreshFailure.unsupported(),
        const TokenRefreshFailure.unavailable(),
      ]) {
        refresher.result = left(failure);
        await expectLater(get('a'), throwsA(isA<DioException>()));
      }
      expect(expiry.expired, 0);
    },
  );

  test('an error on the retry itself is what the caller sees', () async {
    adapter.statusFor = (o) =>
        o.headers['Authorization'] == 'Bearer old' ? 401 : 503;
    await expectLater(
      get('a'),
      throwsA(
        isA<DioException>().having(
          (e) => e.response?.statusCode,
          'status',
          503,
        ),
      ),
    );
  });

  test(
    'the default refresher cannot refresh and the default listener is inert',
    () async {
      expect(
        await const NoTokenRefresher().refresh(),
        left<TokenRefreshFailure, AccessToken>(
          const TokenRefreshFailure.unsupported(),
        ),
      );
      const NoSessionExpiryListener().sessionExpired();
    },
  );
}
