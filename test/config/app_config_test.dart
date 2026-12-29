import 'dart:convert';
import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:template/config/app_config.dart';
import 'package:template/config/config_failure.dart';

import '../helpers/fixtures.dart';

void main() {
  Either<ConfigFailure, AppConfig> parse({
    String appEnv = '',
    String apiBaseUrl = '',
    String sentryDsn = '',
  }) => AppConfig.parse(
    appEnv: appEnv,
    apiBaseUrl: apiBaseUrl,
    sentryDsn: sentryDsn,
  );

  test('defaults to development with a localhost API', () {
    final config = parse().getOrElse((f) => fail('$f'));
    expect(config.environment, AppEnvironment.development);
    expect(config.apiBaseUrl, httpUrlOf('http://localhost:8080'));
    expect(config.sentryDsn, const None());
  });

  test('cleartext http is for development only', () {
    for (final env in ['staging', 'production']) {
      expect(
        parse(appEnv: env, apiBaseUrl: 'http://api.example.com'),
        left<ConfigFailure, AppConfig>(
          const ConfigFailure.invalid('API_BASE_URL', 'http://api.example.com'),
        ),
        reason: env,
      );
      expect(
        parse(appEnv: env, apiBaseUrl: 'https://api.example.com').isRight(),
        isTrue,
        reason: env,
      );
    }
    expect(parse(apiBaseUrl: 'http://192.168.1.5:8080').isRight(), isTrue);
  });

  test('a native flavor must match APP_ENV', () {
    final matching = AppConfig.parse(
      appEnv: 'staging',
      apiBaseUrl: 'https://staging.example.com',
      sentryDsn: '',
      flavor: const Some('staging'),
    );
    expect(matching.isRight(), isTrue);

    final mismatched = AppConfig.parse(
      appEnv: '',
      apiBaseUrl: '',
      sentryDsn: '',
      flavor: const Some('production'),
    );
    expect(
      mismatched,
      left<ConfigFailure, AppConfig>(
        const ConfigFailure.flavorMismatch('production', 'development'),
      ),
    );
  });

  test('rejects an unknown APP_ENV', () {
    expect(
      parse(appEnv: 'prod'),
      left<ConfigFailure, AppConfig>(
        const ConfigFailure.invalid('APP_ENV', 'prod'),
      ),
    );
  });

  test('requires API_BASE_URL outside development', () {
    expect(
      parse(appEnv: 'production'),
      left<ConfigFailure, AppConfig>(
        const ConfigFailure.missing('API_BASE_URL'),
      ),
    );
  });

  test('rejects non-http URLs', () {
    expect(
      parse(appEnv: 'staging', apiBaseUrl: 'ftp://x.com'),
      left<ConfigFailure, AppConfig>(
        const ConfigFailure.invalid('API_BASE_URL', 'ftp://x.com'),
      ),
    );
    expect(
      parse(apiBaseUrl: 'not a url'),
      left<ConfigFailure, AppConfig>(
        const ConfigFailure.invalid('API_BASE_URL', 'not a url'),
      ),
    );
  });

  test('parses a full production config', () {
    final config = parse(
      appEnv: 'production',
      apiBaseUrl: 'https://api.example.com',
      sentryDsn: 'https://key@sentry.example.com/1',
    ).getOrElse((f) => fail('$f'));
    expect(config.environment, AppEnvironment.production);
    expect(config.apiBaseUrl.uri.host, 'api.example.com');
    expect(config.sentryDsn.isSome(), isTrue);
  });

  test('config/<environment>.json exists and is valid for every env', () {
    for (final env in AppEnvironment.values) {
      final file = File('config/${env.name}.json');
      expect(file.existsSync(), isTrue, reason: file.path);
      final json = (jsonDecode(file.readAsStringSync()) as Map<String, dynamic>)
          .cast<String, String>();
      final result = AppConfig.parse(
        appEnv: json['APP_ENV'] ?? '',
        apiBaseUrl: json['API_BASE_URL'] ?? '',
        sentryDsn: json['SENTRY_DSN'] ?? '',
      );
      expect(
        result.map((c) => c.environment),
        right<ConfigFailure, AppEnvironment>(env),
        reason: file.path,
      );
    }
  });
}
