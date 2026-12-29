import 'dart:convert';
import 'dart:typed_data';

import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/config/app_config.dart';
import 'package:template/infrastructure/network/network_module.dart';
import 'package:template/infrastructure/network/no_token_refresher.dart';

class _MockTokens extends Mock implements AccessTokenProvider;

class _MockLogger extends Mock implements AppLogger;

class _NetworkModule extends NetworkModule;

/// Answers every request with `{}` and remembers the last request.
final class _RecordingAdapter implements HttpClientAdapter {
  RequestOptions? last;
  int status = 200;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    last = options;
    return ResponseBody.fromString(
      jsonEncode(<String, Object>{}),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late _MockTokens tokens;
  late _MockLogger logger;
  late _RecordingAdapter adapter;
  late Dio dio;

  setUp(() {
    tokens = _MockTokens();
    logger = _MockLogger();
    adapter = _RecordingAdapter();
    dio = _NetworkModule().dio(
      AppConfig.parse(
        appEnv: 'development',
        apiBaseUrl: 'https://api.example.com/v1/',
        sentryDsn: '',
      ).getOrElse((f) => fail('$f')),
      tokens,
      const NoTokenRefresher(),
      const NoSessionExpiryListener(),
      logger,
    )..httpClientAdapter = adapter;
  });

  test('uses the configured base URL', () async {
    when(() => tokens.accessToken()).thenAnswer((_) async => const None());
    await dio.get<void>('items');
    expect(adapter.last!.uri.toString(), 'https://api.example.com/v1/items');
  });

  test('adds a bearer token when one is available', () async {
    when(() => tokens.accessToken()).thenAnswer(
      (_) async => Some(AccessToken.create('abc').getOrElse((f) => fail('$f'))),
    );
    await dio.get<void>('items');
    expect(adapter.last!.headers['Authorization'], 'Bearer abc');
  });

  test('keeps an Authorization header that is already there', () async {
    when(() => tokens.accessToken()).thenAnswer(
      (_) async => Some(AccessToken.create('abc').getOrElse((f) => fail('$f'))),
    );
    await dio.get<void>(
      'items',
      options: Options(headers: {'Authorization': 'Bearer renewed'}),
    );
    expect(adapter.last!.headers['Authorization'], 'Bearer renewed');
    verifyNever(() => tokens.accessToken());
  });

  test('sends unauthenticated when there is no token', () async {
    when(() => tokens.accessToken()).thenAnswer((_) async => const None());
    await dio.get<void>('items');
    expect(adapter.last!.headers.containsKey('Authorization'), isFalse);
  });

  test('sends unauthenticated when reading the token fails', () async {
    when(() => tokens.accessToken()).thenThrow(Exception('keystore'));
    await dio.get<void>('items');
    expect(adapter.last!.headers.containsKey('Authorization'), isFalse);
  });

  test('logs failures without request details', () async {
    when(() => tokens.accessToken()).thenAnswer((_) async => const None());
    adapter.status = 500;
    await expectLater(
      dio.get<void>('items?secret=1'),
      throwsA(isA<DioException>()),
    );
    final message =
        verify(() => logger.warning(captureAny())).captured.single as String;
    expect(message, contains('/v1/items'));
    expect(message, isNot(contains('secret')));
  });
}
