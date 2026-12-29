# app_biometrics

Biometric (or device-passcode) authentication and an **app lock** that locks
again after the app was in the background, over
[`local_auth`](https://pub.dev/packages/local_auth).

Optional: the app does not depend on this package until you opt in. 100% test
coverage is enforced by `tool/check_packages.dart`.

## Opt in

1. Add `app_biometrics: {path: packages/app_biometrics}` to the app's
   `pubspec.yaml`.
2. Register a lock policy in the app (the package needs one):
   ```dart
   @module
   abstract class LockPolicyModule {
     @lazySingleton
     LockPolicy get lockPolicy => LockPolicy.standard; // 30 s grace period
   }
   ```
3. List the module in `lib/di/injection.dart` (it needs app services):
   `externalPackageModulesAfter: [ExternalModule(AppBiometricsPackageModule)]`
4. `fvm dart run build_runner build --workspace` (stop the watcher first).
5. Wrap the app and add a settings switch:
   ```dart
   MaterialApp.router(
     builder: (context, child) => AppLockGate(
       lock: getIt<AppLock>(),
       texts: lockTexts(context.l10n), // AppLockTexts.create(...)
       child: child!,
     ),
   )
   // settings switch: getIt<AppLock>().enable(reason) / .disable(reason)
   ```

## How it behaves

- `AppLock.state` is `disabled`, `unlocked` or `locked` (exhaustive). A user
  who turned the lock on starts every cold launch `locked`.
- **Enabling and disabling require authenticating first**, so nobody can
  lock themselves out with a lock they cannot pass, and a borrowed unlocked
  phone cannot switch it off. Enabling fails with `notAvailable` on a device
  without a passcode or biometrics.
- **Re-locking:** after the app was paused or hidden for at least the policy's
  grace period (0 s to 1 h). The system prompt itself backgrounds the app on
  some platforms; those events are ignored while it is showing.
- `AppLockGate` hides the content behind a lock screen while locked (the
  content stays alive underneath, so its state is kept, and is hidden from
  sight, input and screen readers) and prompts by itself; the button asks
  again after a cancel. The text is yours (`AppLockTexts`, validated).
- Never throws: failures are `AuthFailure.cancelled`, `rejected`, `lockedOut`,
  `notAvailable` or `failed`. An unreadable saved setting is treated as *off*
  (and logged): being unable to open the app is worse than missing an optional
  lock.
- Biometrics first, with the device passcode as the fallback.

## Native setup (required)

Follow the [`local_auth` setup](https://pub.dev/packages/local_auth#platform-specific):
iOS `NSFaceIDUsageDescription` in `Info.plist` (localized); Android
`USE_BIOMETRIC` permission and a `FlutterFragmentActivity`-based
`MainActivity` with an AppCompat-derived theme; check the page for macOS and
Windows.

This protects the *app UI*. It does not hide content in the task switcher
(use a native privacy screen for that) and is not a substitute for encrypting
sensitive data at rest (see `SecureStorage`).
