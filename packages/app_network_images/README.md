# app_network_images

Cached, accessible network images (cached_network_image).

Optional: the app does not depend on this package until you opt in.
Pure interfaces, validated values and a default implementation; 100% test
coverage is enforced by `tool/check_packages.dart`.

## Opt in

1. Add the dependency to the app's `pubspec.yaml`:
   ```yaml
   dependencies:
     app_network_images:
       path: packages/app_network_images
   ```
2. List the package module in `lib/di/injection.dart`:
   ```dart
   @InjectableInit(
     ignoreUnregisteredTypes: [AppConfig],
     externalPackageModulesBefore: [ExternalModule(AppNetworkImagesPackageModule)],
   )
   ```
   (`import 'package:app_network_images/app_network_images.dart';`)
3. `fvm dart run build_runner build --workspace` (stop the watcher first).

## What it gives you

`AppNetworkImage` takes an `HttpUrl` (so an invalid URL cannot be passed) and
**required** `ImageSemantics`: `described(text)` (1 to 150 characters) or
`decorative`. Loading and error placeholders are built in and follow the theme.
