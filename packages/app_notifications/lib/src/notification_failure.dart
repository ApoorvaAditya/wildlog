import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_failure.freezed.dart';

/// Why a notification operation did not happen.
@freezed
sealed class NotificationFailure with _$NotificationFailure {
  /// The platform has no notification support, or refused the request
  /// (permission not granted, plugin error).
  const factory unavailable() = NotificationUnavailable;
}
