# app_store_prompts

Ask for an app store review at a sensible moment (in_app_review).

Optional: the app does not depend on this package until you opt in.
Pure interfaces, validated values and a default implementation; 100% test
coverage is enforced by `tool/check_packages.dart`.

## Opt in

1. Add the dependency to the app's `pubspec.yaml`:
   ```yaml
   dependencies:
     app_store_prompts:
       path: packages/app_store_prompts
   ```
2. List the package module in `lib/di/injection.dart`:
   ```dart
   @InjectableInit(
     ignoreUnregisteredTypes: [AppConfig],
     externalPackageModulesAfter: [ExternalModule(AppStorePromptsPackageModule)],
   )
   ```
   (`import 'package:app_store_prompts/app_store_prompts.dart';`)
3. `fvm dart run build_runner build --workspace` (stop the watcher first).

## Notes

`ReviewPolicy` (default `standard`: 10 launches, 7 days, then at most every
120 days; custom values are validated) decides from a persisted history, so the prompt cannot fire at
a bad time. The history lives in its own versioned store
(`StorePromptsNamespace`).
