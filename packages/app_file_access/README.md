# app_file_access

File picking behind an interface (file_picker).

Optional: the app does not depend on this package until you opt in.
Pure interfaces, validated values and a default implementation; 100% test
coverage is enforced by `tool/check_packages.dart`.

## Opt in

1. Add the dependency to the app's `pubspec.yaml`:
   ```yaml
   dependencies:
     app_file_access:
       path: packages/app_file_access
   ```
2. List the package module in `lib/di/injection.dart`:
   ```dart
   @InjectableInit(
     ignoreUnregisteredTypes: [AppConfig],
     externalPackageModulesBefore: [ExternalModule(AppFileAccessPackageModule)],
   )
   ```
   (`import 'package:app_file_access/app_file_access.dart';`)
3. `fvm dart run build_runner build --workspace` (stop the watcher first).

## Notes

- Picks return `Either<FilePickFailure, Option<PickedFile>>`; they never throw: cancelling is absence (`None`), not a failure; failures are
  `FileTooLarge` and `FileUnavailable`.
- `FileExtension` and `FileSizeLimit` are validated values, so a malformed
  extension or a non-positive limit cannot be constructed.
- iOS/macOS need the usual `file_picker` setup; macOS sandbox needs the
  `com.apple.security.files.user-selected.read-only` entitlement. See the
  [file_picker docs](https://pub.dev/packages/file_picker).
