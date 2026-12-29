# app_feature_flags

Feature flags interface with typed flags and safe defaults.

Optional: the app does not depend on this package until you opt in.
Pure interfaces, validated values and a default implementation; 100% test
coverage is enforced by `tool/check_packages.dart`.

## Opt in

1. Add the dependency to the app's `pubspec.yaml`:
   ```yaml
   dependencies:
     app_feature_flags:
       path: packages/app_feature_flags
   ```
2. List the package module in `lib/di/injection.dart`:
   ```dart
   @InjectableInit(
     ignoreUnregisteredTypes: [AppConfig],
     externalPackageModulesBefore: [ExternalModule(AppFeatureFlagsPackageModule)],
   )
   ```
   (`import 'package:app_feature_flags/app_feature_flags.dart';`)
3. `fvm dart run build_runner build --workspace` (stop the watcher first).

## What it gives you

- `FeatureFlag` declares a flag with its **default**; `FeatureFlags` resolves
  it. A flag that cannot be fetched resolves to its default, so a backend
  outage never changes app behaviour.
- Declare flags as an enum implementing `FeatureFlag`, with spelled-out
  keys (never `name`: keys are shared with the backend).
- `StaticFeatureFlags` is the default registration (every flag at its
  default; or overrides by key). No vendor SDK is bundled: replace it with
  your backend's adapter in the app.
