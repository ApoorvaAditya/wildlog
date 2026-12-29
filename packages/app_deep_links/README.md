# app_deep_links

Deep links (`myapp://posts/42`) and universal links / App Links
(`https://example.com/posts/42`): an **allowlist policy**, validated links, a
stream of them, and generators for the association files the stores need. Over
[`app_links`](https://pub.dev/packages/app_links).

Optional: the app does not depend on this package until you opt in. 100% test
coverage is enforced by `tool/check_packages.dart`.

## Opt in

1. Add `app_deep_links: {path: packages/app_deep_links}` to the app's
   `pubspec.yaml`.
2. Register a policy in the app (the package needs one):
   ```dart
   @module
   abstract class DeepLinkPolicyModule {
     @lazySingleton
     DeepLinkPolicy get deepLinkPolicy => DeepLinkPolicy.create(
       schemes: {'myapp'},
       hosts: {'example.com'},
     ).getOrElse((f) => throw StateError('invalid link policy: $f'));
   }
   ```
3. List the module in `lib/di/injection.dart`:
   `externalPackageModulesAfter: [ExternalModule(AppDeepLinksPackageModule)]`
4. `fvm dart run build_runner build --workspace` (stop the watcher first).
5. Route links (after the router exists):
   ```dart
   final links = getIt<DeepLinkService>();
   links.initial.map((l) => router.go(l.location));   // the launching link
   links.links.listen((l) => router.go(l.location));  // links while running
   ```
   Unknown locations still land on `NotFoundPage`.

## What it guarantees

- A link becomes a `DeepLink` only if the policy allows it: an owned custom
  scheme, or `https` on an allowed host (no credentials, no non-default port).
  Anything else (another host, `http`, `javascript:`, `file:`) is dropped.
  Custom schemes cannot be `http`, `https`, `file`, `javascript`, `data` and
  similar.
- The result is an in-app `location` (`/posts/42?ref=mail`): always a single
  leading `/` (no protocol-relative `//host`), no encoded slashes inside a
  segment, at most 2048 characters, fragment dropped. Dot segments are
  resolved before it ever gets here.
- Dropped links are logged **without their address** (it may hold tokens).
- Do not trust the *contents* of an accepted link: validate ids and
  parameters in the screen or use case like any other input.

## Native setup (required)

Per Flutter's [deep linking guide](https://docs.flutter.dev/ui/navigation/deep-linking):

- Turn Flutter's own link handling **off** so only this package's allowlist
  decides: Android `<meta-data android:name="flutter_deeplinking_enabled"
  android:value="false"/>` in `AndroidManifest.xml`, iOS `FlutterDeepLinkingEnabled`
  = `false` in `Info.plist`.
- **Android:** an `<intent-filter android:autoVerify="true">` for each `https`
  host (and one for the custom scheme) on the main activity.
- **iOS / macOS:** the *Associated Domains* capability with
  `applinks:example.com`, and a `CFBundleURLTypes` entry for a custom scheme.
- **Host the association files** at `https://example.com/.well-known/`: no
  redirects, `Content-Type: application/json`. Generate them from validated
  inputs:
  ```bash
  fvm dart run packages/app_deep_links/tool/generate_link_files.dart \
    --apple TEAMID123:com.example.app --android com.example.app \
    --sha256 AA:BB:...:FF --paths '/posts/*,/settings'
  ```
  This writes `apple-app-site-association` and `assetlinks.json` into
  `build/link_files/`. Use one `--apple` per flavor bundle id, and the Play
  Console's app signing key SHA-256 when Play App Signing is on.
