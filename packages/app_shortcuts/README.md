# app_shortcuts

Home-screen quick actions (quick_actions).

Optional: the app does not depend on this package until you opt in.
Pure interfaces, validated values and a default implementation; 100% test
coverage is enforced by `tool/check_packages.dart`.

## Opt in

1. Add the dependency to the app's `pubspec.yaml`:
   ```yaml
   dependencies:
     app_shortcuts:
       path: packages/app_shortcuts
   ```
2. List the package module in `lib/di/injection.dart`:
   ```dart
   @InjectableInit(
     ignoreUnregisteredTypes: [AppConfig],
     externalPackageModulesBefore: [ExternalModule(AppShortcutsPackageModule)],
   )
   ```
   (`import 'package:app_shortcuts/app_shortcuts.dart';`)
3. `fvm dart run build_runner build --workspace` (stop the watcher first).

## Notes

Shortcut ids and titles are validated values; `ShortcutService.activations`
streams the chosen shortcut (buffered until the first listener). Supported on iOS and Android only; other platforms get a
no-op. Localize shortcut titles when you register them.
