import 'package:app_notifications/src/notification_types.dart';

/// What the notification service needs from the app. The app registers one
/// (typically from its localized strings).
abstract interface class NotificationSettings {
  /// Name of the Android notification channel, shown in system settings.
  NotificationText get channelName;

  /// Label of the default action on Linux ("Open").
  NotificationText get linuxDefaultActionName;
}
