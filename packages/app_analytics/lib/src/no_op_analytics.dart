import 'package:app_analytics/src/analytics_event.dart';
import 'package:app_analytics/src/analytics_service.dart';
import 'package:app_analytics/src/analytics_user_id.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Sends nothing. The default outside development: analytics stays off until
/// an app registers a real backend (and its consent flow).
@Injectable(as: AnalyticsService, env: ['staging', 'production'])
final class NoOpAnalytics implements AnalyticsService {
  /// Creates the service.
  const new();

  @override
  Future<void> track(AnalyticsEvent event) async {}

  @override
  Future<void> setUserId(Option<AnalyticsUserId> userId) async {}
}
