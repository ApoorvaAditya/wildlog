import 'package:app_core/app_core.dart';
import 'package:dio/dio.dart';

/// Logs method, URL path and status of every request through [AppLogger].
///
/// Never logs headers, query parameters or bodies: they can contain tokens
/// and personal data.
final class LoggingInterceptor extends Interceptor {
  /// Writes to [_logger].
  new(this._logger);

  final AppLogger _logger;

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    _logger.debug(
      '${response.requestOptions.method} '
      '${response.requestOptions.uri.path} -> ${response.statusCode}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _logger.warning(
      '${err.requestOptions.method} ${err.requestOptions.uri.path} failed: '
      '${err.type.name} ${err.response?.statusCode ?? ''}',
    );
    handler.next(err);
  }
}
