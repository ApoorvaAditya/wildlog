import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:template/config/app_config.dart';
import 'package:template/infrastructure/network/interceptors/auth_interceptor.dart';
import 'package:template/infrastructure/network/interceptors/logging_interceptor.dart';
import 'package:template/infrastructure/network/interceptors/token_refresh_interceptor.dart';

/// Provides the app's single configured [Dio].
///
/// Feature code never injects [Dio] directly: it is only consumed by
/// Retrofit API clients (`data/datasources/<x>_api.dart`), which in turn sit
/// behind the feature's data-source interface.
@module
abstract class NetworkModule {
  /// Dio with the configured base URL, timeouts and interceptors.
  @lazySingleton
  Dio dio(
    AppConfig config,
    AccessTokenProvider tokens,
    TokenRefresher refresher,
    SessionExpiryListener expiry,
    AppLogger logger,
  ) {
    final dio = Dio(
      BaseOptions(
        baseUrl: config.apiBaseUrl.uri.toString(),
        connectTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: {'Accept': 'application/json'},
      ),
    );
    // Order matters: the token is attached first; a 401 is then renewed and
    // retried (through the same `dio`, hence the late registration) before
    // the logger sees what is left.
    dio.interceptors.addAll([
      AuthInterceptor(tokens),
      TokenRefreshInterceptor(dio, refresher, expiry),
      LoggingInterceptor(logger),
    ]);
    return dio;
  }
}
