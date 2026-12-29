// The one place that reads them; all others get an `AppConfig`.
// ignore_for_file: do_not_use_environment

import 'package:app_core/app_core.dart';
import 'package:flutter/services.dart' show appFlavor;
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:template/config/config_failure.dart';

part 'app_config.freezed.dart';

/// Validated build-time configuration. See `config/README.md`.
///
/// Every field is a validated type, and the only way to get an `AppConfig`
/// is [parse] (or [fromEnvironment]): a relative or non-http URL, or a
/// cleartext (`http`) API outside development, cannot be represented.
///
/// Created once in bootstrap and registered in DI; read it by injecting
/// [AppConfig], never via `String.fromEnvironment` elsewhere.
///
/// `copyWith` is disabled: it would let callers skip those rules.
@Freezed(copyWith: false)
abstract class AppConfig with _$AppConfig {
  const new _();

  const factory _internal({
    required AppEnvironment environment,
    required HttpUrl apiBaseUrl,
    required Option<HttpUrl> sentryDsn,
  }) = _AppConfig;

  /// Reads and validates the values compiled in with
  /// `--dart-define-from-file`.
  static Either<ConfigFailure, AppConfig> fromEnvironment() => parse(
    appEnv: const String.fromEnvironment('APP_ENV'),
    apiBaseUrl: const String.fromEnvironment('API_BASE_URL'),
    sentryDsn: const String.fromEnvironment('SENTRY_DSN'),
    flavor: Option.fromNullable(appFlavor),
  );

  /// Validates raw values. Empty strings mean "not provided".
  ///
  /// `APP_ENV` defaults to development, where `API_BASE_URL` defaults to
  /// `http://localhost:8080`; staging and production require it.
  ///
  /// [flavor] is the native build flavor (`--flavor`), `None` for unflavored
  /// builds (web, Linux, Windows, tests). When set it must equal the
  /// environment, so a production build cannot run with development config.
  static Either<ConfigFailure, AppConfig> parse({
    required String appEnv,
    required String apiBaseUrl,
    required String sentryDsn,
    Option<String> flavor = const None(),
  }) {
    final environment = appEnv.isEmpty
        ? right<ConfigFailure, AppEnvironment>(AppEnvironment.development)
        : Option.fromNullable(AppEnvironment.values.asNameMap()[appEnv])
              .toEither(() => ConfigFailure.invalid('APP_ENV', appEnv));

    return environment
        .filterOrElse(
          (env) => flavor.match(() => true, (f) => f == env.name),
          (env) => ConfigFailure.flavorMismatch(
            flavor.getOrElse(() => ''),
            env.name,
          ),
        )
        .flatMap(
          (env) =>
              _httpUrl(
                    'API_BASE_URL',
                    apiBaseUrl.isEmpty && env == AppEnvironment.development
                        ? 'http://localhost:8080'
                        : apiBaseUrl,
                  )
                  .filterOrElse(
                    // Cleartext is for local development only.
                    (api) =>
                        env == AppEnvironment.development ||
                        api.uri.isScheme('https'),
                    (api) =>
                        ConfigFailure.invalid('API_BASE_URL', api.toString()),
                  )
                  .flatMap(
                    (api) => _optionalHttpUrl('SENTRY_DSN', sentryDsn).map(
                      (dsn) => AppConfig._internal(
                        environment: env,
                        apiBaseUrl: api,
                        sentryDsn: dsn,
                      ),
                    ),
                  ),
        );
  }

  static Either<ConfigFailure, HttpUrl> _httpUrl(String key, String raw) =>
      raw.isEmpty
      ? left(ConfigFailure.missing(key))
      : HttpUrl.create(raw).mapLeft((_) => ConfigFailure.invalid(key, raw));

  static Either<ConfigFailure, Option<HttpUrl>> _optionalHttpUrl(
    String key,
    String raw,
  ) => raw.isEmpty ? right(const None()) : _httpUrl(key, raw).map(Some.new);
}
