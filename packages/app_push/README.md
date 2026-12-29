# app_push

Push notifications that depend on neither a transport nor a backend. Two
interfaces to implement, and the flow that connects them:

| Interface | Question it answers | Adapters |
|-----------|--------------------|----------|
| `PushService` | How do messages reach this device? | [`app_push_fcm`](../app_push_fcm) (FCM, and APNs underneath on Apple) |
| `PushTokenRegistrar` | Where are device tokens stored so a server can send? | [`app_supabase`](../app_supabase) (a Supabase table) |

Swap either one without touching the other or the app. (UnifiedPush for
de-Googled Android would be another `PushService`.)

Optional: the app does not depend on this package until you opt in. Pure Dart,
100% test coverage enforced by `tool/check_packages.dart`.

## What it gives you

- `PushToken` (validated; never printed), `PushPlatform`, `PushPermission`
  (`granted`, `provisional`, `denied`, `notDetermined`), `PushMessage` and
  `PushFailure`.
- `PushService`: `permission`, `requestPermission`, `token`, `tokenChanges`,
  `foregroundMessages`, `openedMessages`, `launchMessage`, `deleteToken`.
- **`PushRegistration`**: keeps the backend's token list right. A token is
  registered while a user is signed in and notifications are allowed,
  re-registered (and the old one removed) when it rotates, and removed on
  sign-out, so the previous account stops getting this device's pushes.

## Using it

```dart
final registration = getIt<PushRegistration>();

// From the app's auth-state listener:
auth.states.listen((state) => switch (state) {
  AuthSignedIn() => registration.signedIn(),
  AuthSignedOut() => registration.signedOut(),
  AuthRecoveringPassword() => null,
});

// From a "turn on notifications" button, ideally when the user can see why:
final result = await registration.enable();   // asks the system dialog
```

Ask for permission at a moment that makes sense, not at launch: on iOS you get
one system prompt, and a refusal can only be undone in system settings.

Handle taps with `launchMessage` (the app was closed) and `openedMessages` (it
was in the background): read your own `data` fields and route with the typed
routes (see `app_deep_links`). Treat `data` as untrusted input.

## Opt in

1. Add `app_push` and an adapter for each interface to the app's `pubspec.yaml`.
2. List the modules in `lib/di/injection.dart` (`externalPackageModulesAfter`).
3. Build: `fvm dart run build_runner build --workspace` (stop the watcher first).
