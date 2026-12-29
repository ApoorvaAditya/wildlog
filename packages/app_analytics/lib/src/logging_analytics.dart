import 'package:app_analytics/src/analytics_event.dart';
import 'package:app_analytics/src/analytics_service.dart';
import 'package:app_analytics/src/analytics_user_id.dart';
import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Writes events to the debug log instead of a backend, so instrumentation can
/// be checked in development. Registered for the `development` environment.
@Injectable(as: AnalyticsService, env: ['development'])
final class LoggingAnalytics implements AnalyticsService {
  /// Creates the service on top of [_logger].
  const new(this._logger);

  final AppLogger _logger;

  @override
  Future<void> track(AnalyticsEvent event) async {
    final parameters = event.parameters.entries
        .map((entry) => '${entry.key.value}=${_describe(entry.value)}')
        .join(', ');
    _logger.debug('analytics: ${event.name.value}($parameters)');
  }

  @override
  Future<void> setUserId(Option<AnalyticsUserId> userId) async => _logger.debug(
    'analytics: user ${userId.match(() => 'cleared', (_) => 'set')}',
  );

  String _describe(AnalyticsValue value) => switch (value) {
    AnalyticsText(:final value) => '"$value"',
    AnalyticsNumber(:final value) => '$value',
    AnalyticsFlag(:final value) => '$value',
  };
}
