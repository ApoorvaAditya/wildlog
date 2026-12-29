# app_permissions

Runtime permissions behind an interface (permission_handler).

Optional: the app does not depend on this package until you opt in.
Pure interfaces, validated values and a default implementation; 100% test
coverage is enforced by `tool/check_packages.dart`.

## Opt in

1. Add the dependency to the app's `pubspec.yaml`:
   ```yaml
   dependencies:
     app_permissions:
       path: packages/app_permissions
   ```
2. List the package module in `lib/di/injection.dart`:
   ```dart
   @InjectableInit(
     ignoreUnregisteredTypes: [AppConfig],
     externalPackageModulesBefore: [ExternalModule(AppPermissionsPackageModule)],
   )
   ```
   (`import 'package:app_permissions/app_permissions.dart';`)
3. `fvm dart run build_runner build --workspace` (stop the watcher first).

## Native setup (required)

`permission_handler` only compiles the permissions you enable:

- **iOS**: in `ios/Podfile` `post_install`, set the `PERMISSION_*=1` macros for
  the permissions you use, and add the matching `NS*UsageDescription` strings
  to `Info.plist` (localized).
- **Android**: add the `<uses-permission>` entries to `AndroidManifest.xml`.
- **macOS**: add the entitlements for the capability.

See the [permission_handler setup guide](https://pub.dev/packages/permission_handler#setup).

Permission types are a closed enum and results are a sealed state
`PermissionOutcome` (`granted`, `denied`, `permanentlyDenied`, `restricted`,
`limited`), so the UI must handle each.
