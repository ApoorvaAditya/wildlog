import 'package:app_notifications/src/notification_failure.dart';
import 'package:app_notifications/src/notification_types.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

/// Shows local notifications. Never throws. It does not ask for the
/// notification permission: request it first with the permissions package
/// (or the platform's own flow).
abstract interface class NotificationService {
  /// Shows (or replaces) the notification with [id]; a failure when the
  /// platform did not accept it.
  @useResult
  Future<Either<NotificationFailure, Unit>> show(
    NotificationId id,
    NotificationContent content,
  );

  /// Removes the notification with [id], if it is showing.
  @useResult
  Future<Either<NotificationFailure, Unit>> cancel(NotificationId id);

  /// Removes every notification of this app.
  @useResult
  Future<Either<NotificationFailure, Unit>> cancelAll();

  /// The ids of notifications the user tapped, including the one that
  /// launched the app. Buffered until the first (and only) listener
  /// subscribes.
  Stream<NotificationId> get taps;
}
