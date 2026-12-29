# app_notifications

Local notifications behind an interface (flutter_local_notifications).

Optional: the app does not depend on this package until you opt in.
Pure interfaces, validated values and a default implementation; 100% test
coverage is enforced by `tool/check_packages.dart`.

## Opt in

1. Add the dependency to the app's `pubspec.yaml`:
   ```yaml
   dependencies:
     app_notifications:
       path: packages/app_notifications
   ```
2. List the package module in `lib/di/injection.dart`:
   ```dart
   @InjectableInit(
     ignoreUnregisteredTypes: [AppConfig],
     externalPackageModulesAfter: [ExternalModule(AppNotificationsPackageModule)],
   )
   ```
   (`import 'package:app_notifications/app_notifications.dart';`)
   The app must also register a `NotificationSettings`.
3. `fvm dart run build_runner build --workspace` (stop the watcher first).

## Native setup

Follow the [flutter_local_notifications setup](https://pub.dev/packages/flutter_local_notifications):
Android notification permission (13+) and icon, iOS/macOS usage and
`AppDelegate` changes. Notification ids and text are validated values.

The app registers a `NotificationSettings` (Android channel name and the
Linux default action label).
Push (FCM/APNs) is **not** included: it needs a Firebase/APNs project and is
added per app.
