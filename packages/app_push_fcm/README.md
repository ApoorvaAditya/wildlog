# app_push_fcm

A `PushService` for [`app_push`](../app_push) over Firebase Cloud Messaging
(APNs underneath on iOS and macOS). It only *delivers*: use a
`PushTokenRegistrar` (for example `app_supabase`) to store tokens and your
server to send.

Firebase is used as a free delivery pipe: FCM has no usage fee, and you need it
(or APNs directly) because iOS only accepts pushes through APNs and Android
devices are reached through Google's push service.

Optional: the app does not depend on this package until you opt in. 100% test
coverage enforced by `tool/check_packages.dart`, except the thin Firebase SDK
calls (`// coverage:ignore`), which need a Firebase project and a device.

## Opt in

1. Create a Firebase project and add your apps. Generate `firebase_options.dart`
   with the FlutterFire CLI (`dart pub global run flutterfire_cli:flutterfire
   configure`). Keep one Firebase project per environment/flavor if you use
   flavors.
2. Add `app_push_fcm` to the app's `pubspec.yaml`.
3. Register the options (and the logger the package needs is already there):
   ```dart
   @module
   abstract class FirebaseSettingsModule {
     @lazySingleton
     FirebaseOptions get firebaseOptions => DefaultFirebaseOptions.currentPlatform;
   }
   ```
4. List `AppPushFcmPackageModule` in `externalPackageModulesAfter`, then build.
   The package initialises Firebase itself (once) before `runApp`.

It registers the `PushService` and the `PushDevice` (the platform the token
belongs to) that `PushRegistration` needs.

## Native setup (required)

- **iOS/macOS:** enable the *Push Notifications* and *Background Modes >
  Remote notifications* capabilities, and upload an APNs authentication key
  (`.p8`) to the Firebase console (Project settings > Cloud Messaging).
- **Android 13+:** add `<uses-permission
  android:name="android.permission.POST_NOTIFICATIONS"/>`; the package's
  `requestPermission` shows the system dialog.
- **Background and terminated messages:** register a top-level handler before
  `runApp`, in `bootstrap` or `main.dart`:
  ```dart
  @pragma('vm:entry-point')
  Future<void> _onBackgroundMessage(RemoteMessage message) async {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    // keep this short: no UI, no dependency injection
  }
  // ...
  FirebaseMessaging.onBackgroundMessage(_onBackgroundMessage);
  ```
- Notifications *with* a `notification` payload are shown by the system while
  the app is in the background; "data-only" messages are for your own handler.

## A note on tokens

`firebase_messaging` 17 deprecates `getToken`/`onTokenRefresh`/`deleteToken` in
favour of `register()`/`onRegistered` (an installation id). This package still
uses the token calls, because FCM's HTTP v1 send API takes a registration
token, and the replacement was not yet documented for server-side sending when
this was written. Check the Firebase docs before upgrading and switch the
three calls in `FirebaseFcmClient` if the server-side story is settled.
