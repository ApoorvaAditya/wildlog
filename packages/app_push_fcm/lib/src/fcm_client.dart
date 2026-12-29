import 'package:app_push/app_push.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fpdart/fpdart.dart';

/// What the FCM service needs from Firebase, in the package's own types. The
/// production implementation is [FirebaseFcmClient]; keeping this seam small
/// lets the service's behaviour be tested without Firebase.
abstract interface class FcmClient {
  /// The current permission.
  Future<PushPermission> permission();

  /// Asks the user (system dialog) and returns the answer.
  Future<PushPermission> requestPermission();

  /// The raw FCM token, if there is one.
  Future<String?> token();

  /// Raw tokens as FCM rotates them.
  Stream<String> get tokenRefreshes;

  /// Messages that arrive while the app is open.
  Stream<PushMessage> get foreground;

  /// Messages opened from the notification tray (app in the background).
  Stream<PushMessage> get opened;

  /// The message that launched the app, if any.
  Future<PushMessage?> get initialMessage;

  /// Deletes this device's token.
  Future<void> deleteToken();
}

/// [FcmClient] over `firebase_messaging`.
///
/// The Firebase calls are thin delegations that need the platform (a Firebase
/// project, a device), so they are exercised by running the app; the mappings
/// they use ([messageOf], [permissionOf]) are tested.
final class FirebaseFcmClient implements FcmClient {
  // coverage:ignore-start
  // Delegations to the Firebase SDK; they need a Firebase app and a device.
  const new _(this._messaging);

  /// Initialises Firebase with [options] (a no-op if the app already did)
  /// and returns the client.
  static Future<FirebaseFcmClient> start(FirebaseOptions options) async {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(options: options);
    }
    return FirebaseFcmClient._(FirebaseMessaging.instance);
  }

  final FirebaseMessaging _messaging;

  @override
  Future<PushPermission> permission() async => permissionOf(
    (await _messaging.getNotificationSettings()).authorizationStatus,
  );

  @override
  Future<PushPermission> requestPermission() async =>
      permissionOf((await _messaging.requestPermission()).authorizationStatus);

  // firebase_messaging 17 deprecates tokens in favour of register() and
  // onRegistered (an installation id). FCM's HTTP v1 send API still takes a
  // registration token, which is what a server sends to, so the token calls
  // are kept until the replacement is documented for server-side sending.
  @override
  // ignore: deprecated_member_use (see above)
  Future<String?> token() => _messaging.getToken();

  @override
  // ignore: deprecated_member_use (see above)
  Stream<String> get tokenRefreshes => _messaging.onTokenRefresh;

  @override
  Stream<PushMessage> get foreground =>
      FirebaseMessaging.onMessage.map(messageOf);

  @override
  Stream<PushMessage> get opened =>
      FirebaseMessaging.onMessageOpenedApp.map(messageOf);

  @override
  Future<PushMessage?> get initialMessage async {
    final message = await _messaging.getInitialMessage();
    return message == null ? null : messageOf(message);
  }

  @override
  // ignore: deprecated_member_use (see above)
  Future<void> deleteToken() => _messaging.deleteToken();
  // coverage:ignore-end

  /// The package's message for an FCM [message]. Data values are turned into
  /// strings; an empty title or body counts as absent.
  static PushMessage messageOf(RemoteMessage message) => PushMessage(
    id: Option.fromNullable(message.messageId).filter((s) => s.isNotEmpty),
    title: Option.fromNullable(message.notification?.title)
        .filter((s) => s.isNotEmpty),
    body: Option.fromNullable(message.notification?.body)
        .filter((s) => s.isNotEmpty),
    data: {
      for (final entry in message.data.entries) entry.key: '${entry.value}',
    },
  );

  /// The package's permission for an FCM [status].
  static PushPermission permissionOf(AuthorizationStatus status) =>
      switch (status) {
        AuthorizationStatus.authorized => PushPermission.granted,
        AuthorizationStatus.provisional => PushPermission.provisional,
        AuthorizationStatus.denied ||
        AuthorizationStatus.deniedPermanently => PushPermission.denied,
        AuthorizationStatus.notDetermined => PushPermission.notDetermined,
      };
}
