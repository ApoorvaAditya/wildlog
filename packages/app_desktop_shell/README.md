# app_desktop_shell

Desktop window and tray configuration (window_manager, tray_manager).

Optional: the app does not depend on this package until you opt in.
Pure interfaces, validated values and a default implementation; 100% test
coverage is enforced by `tool/check_packages.dart`.

## Opt in

1. Add the dependency to the app's `pubspec.yaml`:
   ```yaml
   dependencies:
     app_desktop_shell:
       path: packages/app_desktop_shell
   ```
2. List the package module in `lib/di/injection.dart`:
   ```dart
   @InjectableInit(
     ignoreUnregisteredTypes: [AppConfig],
     externalPackageModulesAfter: [ExternalModule(AppDesktopShellPackageModule)],
   )
   ```
   (`import 'package:app_desktop_shell/app_desktop_shell.dart';`)
   The app must also register a `DesktopShellSettings`.
3. `fvm dart run build_runner build --workspace` (stop the watcher first).

## Notes

- `DesktopWindowConfig` validates the title and sizes (minimum never larger
  than the initial size); `TrayConfig` needs at least one item with distinct
  ids.
- The app registers a `DesktopShellSettings` (from its localized strings and
  branding). The shell is a typestate: it exists only after the window and
  tray are configured. Does nothing on mobile and web.
- Native window/tray calls need a real desktop, so they are excluded from the
  coverage gate with justification and verified by running the app.
