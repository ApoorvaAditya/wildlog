import 'package:app_analytics/src/analytics_event.dart';
import 'package:app_analytics/src/analytics_user_id.dart';
import 'package:fpdart/fpdart.dart';

/// Sends usage analytics to a backend.
///
/// Implementations never throw and drop events when the backend is
/// unavailable. The default registrations send nothing (`NoOpAnalytics`) or
/// only log (`LoggingAnalytics`); a backend adapter (Firebase, PostHog, ...)
/// is registered by the app that chooses one.
abstract interface class AnalyticsService {
  /// Records [event].
  Future<void> track(AnalyticsEvent event);

  /// Associates later events with [userId]; `None` on sign-out.
  Future<void> setUserId(Option<AnalyticsUserId> userId);
}
