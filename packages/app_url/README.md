# app_url

Opens web links, the mail composer and the phone dialer through validated
targets, over [`url_launcher`](https://pub.dev/packages/url_launcher).

Optional: the app does not depend on this package until you opt in. 100% test
coverage is enforced by `tool/check_packages.dart`.

## Opt in

1. Add `app_url: {path: packages/app_url}` to the app's `pubspec.yaml`.
2. List the module in `lib/di/injection.dart`:
   `externalPackageModulesBefore: [ExternalModule(AppUrlPackageModule)]`
3. `fvm dart run build_runner build --workspace` (stop the watcher first).

## What it gives you

- `UrlService`: `openWebLink(HttpUrl, {mode})`, `composeEmail(EmailAddress,
  {subject, body})`, `call(PhoneNumber)`. Each returns
  `Either<LaunchFailure, Unit>` and never throws.
- **Unrepresentable bad links:** web links take an `HttpUrl`, so `javascript:`,
  `file:` and relative URLs cannot be passed. `EmailAddress` and `PhoneNumber`
  are validated (phone separators are removed). Email subject and body are
  percent-encoded (not `+`) so mail clients show them correctly.
- `LinkMode.externalApp` (default browser) or `LinkMode.inApp` (in-app
  browser sheet).
- `LaunchFailure.cannotOpen` (no mail app, no dialer, ...) versus `failed`.

## Native setup

The service calls `launchUrl` directly and never `canLaunchUrl`, so the
Android `<queries>` and iOS `LSApplicationQueriesSchemes` entries (which
`url_launcher` documents for `canLaunchUrl`) are not needed. Check the
[`url_launcher` setup notes](https://pub.dev/packages/url_launcher#installation)
if you add custom schemes. macOS needs the network-client entitlement, which
the template already sets.
