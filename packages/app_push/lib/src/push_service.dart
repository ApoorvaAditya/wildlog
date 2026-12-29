import 'package:app_push/src/push_types.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

/// How push messages reach this device. Implemented by an adapter for a
/// transport (FCM and APNs, UnifiedPush, ...). Never throws.
abstract interface class PushService {
  /// The current permission, without asking.
  Future<PushPermission> permission();

  /// Asks the user for permission (the system dialog, once; afterwards the
  /// answer is just returned).
  @useResult
  Future<Either<PushFailure, PushPermission>> requestPermission();

  /// This device's token, once permission allows one.
  Future<Option<PushToken>> token();

  /// A new token, whenever the transport rotates it. Register each one.
  Stream<PushToken> get tokenChanges;

  /// Messages that arrive while the app is open.
  Stream<PushMessage> get foregroundMessages;

  /// Messages the user opened from the notification tray while the app was
  /// in the background.
  Stream<PushMessage> get openedMessages;

  /// The message that launched the app from a terminated state, if any (read
  /// once at startup).
  Option<PushMessage> get launchMessage;

  /// Forgets this device's token (on sign-out), so the old account stops
  /// receiving this device's notifications.
  @useResult
  Future<Either<PushFailure, Unit>> deleteToken();
}

/// Where device tokens are stored so a server can send to them. Implemented by
/// an adapter for a backend (Supabase table, your REST API, ...). Never
/// throws.
abstract interface class PushTokenRegistrar {
  /// Stores [token] for the signed-in user.
  @useResult
  Future<Either<PushFailure, Unit>> register(
    PushToken token,
    PushPlatform platform,
  );

  /// Removes [token] (the user signed out, or the token was rotated).
  @useResult
  Future<Either<PushFailure, Unit>> unregister(PushToken token);
}
