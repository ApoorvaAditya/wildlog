# app_desktop_update

Tell a desktop app that a newer version exists, when it is distributed outside
the app stores (a download from your site or GitHub Releases). For apps in the
stores use `app_update`.

Optional: the app does not depend on this package until you opt in. 100% test
coverage is enforced by `tool/check_packages.dart`.

## How it works

You host a JSON feed anywhere that serves static files over **HTTPS**:

```json
{
  "latest": {
    "version": "1.4.0",
    "notes": "What changed (optional).",
    "downloads": {
      "macos": "https://example.com/app-1.4.0.dmg",
      "windows": "https://example.com/app-1.4.0.msix",
      "linux": "https://example.com/app-1.4.0.AppImage"
    }
  },
  "minimumVersion": "1.2.0"
}
```

`DesktopUpdateChecker.check()` reads it and returns an `Either`:

- `upToDate`;
- `available(release, download)`: a newer version exists;
- `required(release, download)`: the installed version is below
  `minimumVersion`, so block the app until it is updated.

`openDownload(download)` sends the user to the page. It does not install
anything.

Everything untrusted fails closed: a feed or download that is not `https`, a
feed larger than 256 KB, an invalid version, or a release with no download is a
`badFeed`; no connection is `unavailable`. Nothing throws.

## Opt in

1. Add the dependency to the app's `pubspec.yaml`:
   ```yaml
   dependencies:
     app_desktop_update:
       path: packages/app_desktop_update
   ```
2. Register the feed in an app module:
   ```dart
   @module
   abstract class DesktopUpdateSettingsModule {
     @lazySingleton
     DesktopUpdateSettings desktopUpdateSettings() => DesktopUpdateSettings(
       feedUrl: SecureUrl.create('https://example.com/app/feed.json')
           .getOrElse((f) => throw StateError('$f')),
     );
   }
   ```
3. List `AppDesktopUpdatePackageModule` in `externalPackageModulesAfter` in
   `lib/di/injection.dart` (it needs `AppInfo` and the settings), then
   `fvm dart run build_runner build --workspace`.

## In-place updates

This package only reports and links. To install updates in place, Sparkle
(macOS) and WinSparkle (Windows) can sit behind the same
`DesktopUpdateChecker` interface; they need native setup and signing keys (keep
those in CI secrets, never in the repository) and do not cover Linux, which the
feed does.
