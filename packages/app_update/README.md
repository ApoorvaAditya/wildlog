# app_update

Update prompts over [`upgrader`](https://pub.dev/packages/upgrader): a
validated version and policy, a closed `UpdateStatus`, and a gate that shows
the prompt with your own localized text.

Optional: the app does not depend on this package until you opt in. 100% test
coverage is enforced by `tool/check_packages.dart`.

## Opt in

1. Add the dependency to the app's `pubspec.yaml`:
   ```yaml
   dependencies:
     app_update:
       path: packages/app_update
   ```
2. Register a policy in the app (the package needs one):
   ```dart
   @module
   abstract class UpdateSettingsModule {
     @lazySingleton
     UpdatePolicy get updatePolicy => UpdatePolicy.standard;
   }
   ```
   Build a custom one with `UpdatePolicy.create(snooze: ..., minimumVersion:
   Some(AppVersion...))`.
3. List the package module in `lib/di/injection.dart`:
   ```dart
   @InjectableInit(
     ignoreUnregisteredTypes: [AppConfig],
     externalPackageModulesAfter: [ExternalModule(AppUpdatePackageModule)],
   )
   ```
4. `fvm dart run build_runner build --workspace` (stop the watcher first).
5. Show the prompt above the app, with localized text:
   ```dart
   MaterialApp.router(
     builder: (context, child) => AppUpdateGate(
       checker: getIt<UpgraderUpdateChecker>(),
       texts: updateTexts(context.l10n), // UpdatePromptTexts.create(...)
       navigatorKey: router.routerDelegate.navigatorKey,
       child: child!,
     ),
   )
   ```

## How it behaves

- **Where versions come from:** `upgrader` reads the App Store lookup endpoint
  (iOS) and the public Play Store listing page (Android). Both are unofficial
  interfaces that the stores could change; when a lookup fails the status is
  `UpdateStatus.unknown` and the user is never blocked. macOS, Windows, Linux
  and web have no store configured by default, so they report `unknown`.
  Debug and sideloaded builds are not in the stores, so they report `unknown`
  too.
- **Status:** `UpdateChecker.check()` returns `upToDate`, `available`,
  `required` or `unknown`; the UI must handle each.
- **Optional update:** Update, Later (quiet for the policy's snooze, 1 to 365
  days) and Ignore (this version only).
- **Required update:** shown when the installed version is below
  `UpdatePolicy.minimumVersion`, or the store listing marks it critical. Only
  Update is offered and the dialog cannot be dismissed. The minimum version is
  fixed at build time unless the app builds the policy from something remote
  (for example a feature-flag or config value) before registering it.
- **Why not `UpgradeAlert`:** `upgrader`'s own dialog needs the legacy
  Material library, which this template's `material_ui` roots do not provide.
  `upgrader` decides *whether* to prompt; `AppUpdateGate` draws the prompt, so
  the text is yours (`UpdatePromptTexts`: validated, `{version}` placeholder in
  the body) and no strings are baked in.
- **Android's in-app update API** (background download inside the app) is not
  used: the prompt sends users to the store page.

Avoid `pumpAndSettle` while the gate's dialog is animating in tests; pump a
fixed duration.
