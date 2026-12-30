# Wildlog

A personal log of national park visits: a map of the parks with your counts,
a status for each park (completed, mostly complete, need to go back, not
visited) and, next, a log of visits. US national parks for now (all 64,
Chiricahua included); the park list is a data file, so the app can grow to
other countries. iPhone, Android and web.

Built on the Flutter template below. Park data and map notes are in
[`docs/park-data.md`](docs/park-data.md).

---

# Flutter template

A Flutter app template built on Domain-Driven Design and Clean Architecture,
with one goal: **invalid states are unrepresentable**. If a state makes no
sense, neither the user nor the code can construct it, because the type
system does not allow it. The app does not crash on bad data, configuration,
storage or network errors.

[`AGENTS.md`](AGENTS.md) is the full rulebook (it is also the brief for AI
coding agents). This page is the quick start.

## What is in the box

| Area | What you get |
|------|--------------|
| Architecture | DDD layers per feature (domain, application, data, presentation), `Either`/`Option` errors, validated value objects, freezed unions, exhaustive `switch`es |
| State, routing, DI | bloc, `flutter_hooks` (no hand-disposed controllers), `go_router` with typed routes (`go_router_builder`), `get_it` + `injectable` |
| Network | `dio` + `retrofit`, `guardNetwork` mapping every failure to a value, connectivity, auth-token interface |
| Storage | Hive (`hive_ce`) behind interfaces, one versioned store per feature with migrations; secrets in secure storage |
| Config | `config/<env>.json` validated at startup, native flavors (Android, iOS, macOS) |
| Observability | Logger, Sentry (off unless a DSN is set), obfuscated release builds with symbol upload |
| UI | Material 3 theming (light, dark, high contrast), **Liquid Glass** controls on iOS/macOS 26+, accessibility and i18n (en, es) as first-class rules |
| Features | `parks` (map, list, park pages, statuses), `visits` (domain model), `settings` (theme, language, clear offline data) |
| Tests | Unit, bloc, widget, accessibility, goldens, headless end-to-end; **100% line coverage enforced** |
| Tooling | Mason brick for new features, app rename script, release build script, flavor and icon generators |
| Optional packages | Twenty-six opt-in packages in `packages/` (below) |

## Getting started

The toolchain is pinned with [FVM](https://fvm.app) (`.fvmrc`). Always go
through it.

```bash
fvm use          # installs it and links .fvm, which the editor needs too
fvm flutter pub get
fvm dart run build_runner build --workspace    # generated files are committed too
fvm flutter run --dart-define-from-file=config/development.json
```

Pick an environment with `--dart-define-from-file=config/<env>.json` and, on
Android, iOS and macOS, the matching native flavor:

```bash
fvm flutter run --flavor development --dart-define-from-file=config/development.json
```

The flavor and `APP_ENV` must agree, otherwise the app shows the startup
error screen instead of running misconfigured. VS Code launch configs exist
for every combination. Build-time config is **not secret**: see
[`config/README.md`](config/README.md).

Keep one watcher running while you work (stop it before a one-off build):

```bash
fvm dart run build_runner watch --workspace
```

## Make it your own

```bash
fvm dart run tool/rename_app.dart --package my_app \
  --bundle-id com.example.myapp --display-name "My App" --dry-run
```

It changes the package name, bundle/application ids (per flavor) and display
name on every platform; drop `--dry-run` to apply it. Then replace the
placeholder icon (`assets/icon/app_icon.png`, `app_icon_foreground.png`) and
run `fvm dart run flutter_launcher_icons`, and update `appTitle` in the ARB
files.

## Add a feature

```bash
fvm dart pub global run mason_cli:mason make feature --name "note" --package my_app
```

The brick generates a complete, tested feature and wires it in (storage
namespace, ARB keys, route). See [`bricks/feature/README.md`](bricks/feature/README.md).
For a feature that talks to a server, copy the shape of `lib/features/posts`.

## Optional packages

Everything the app does not always need is a workspace package the app opts
into. Each has its own README with native setup.

| Package | Purpose |
|---------|---------|
| [`app_analytics`](packages/app_analytics) | Analytics interface, validated events |
| [`app_feature_flags`](packages/app_feature_flags) | Typed flags with safe defaults |
| [`app_permissions`](packages/app_permissions) | Runtime permissions |
| [`app_file_access`](packages/app_file_access) | File picking with size/type limits |
| [`app_network_images`](packages/app_network_images) | Cached images with required semantics |
| [`app_shortcuts`](packages/app_shortcuts) | Home-screen quick actions |
| [`app_skeleton`](packages/app_skeleton) | Shimmer loading placeholders in the shape of the content |
| [`app_desktop_shell`](packages/app_desktop_shell) | Window and tray configuration |
| [`app_store_prompts`](packages/app_store_prompts) | Store review prompts with a safe policy |
| [`app_update`](packages/app_update) | Update prompts (required or optional) over `upgrader` |
| [`app_url`](packages/app_url) | Open web links, email composer and dialer safely |
| [`app_share`](packages/app_share) | System share sheet with validated content |
| [`app_biometrics`](packages/app_biometrics) | Biometric auth and an app lock gate |
| [`app_deep_links`](packages/app_deep_links) | Allowlisted deep links, universal links, association file generator |
| [`app_privacy`](packages/app_privacy) | Consent (defaults to no) and account deletion flow |
| [`app_responsive`](packages/app_responsive) | Window size classes, fold-aware two-pane, adaptive navigation |
| [`app_purchases`](packages/app_purchases) | In-app purchases and subscriptions with server verification |
| [`app_ads`](packages/app_ads) | AdMob ads (all formats), personalised or not, with children settings |
| [`app_auth`](packages/app_auth) | Backend-independent authentication interface |
| [`app_supabase`](packages/app_supabase) | Supabase adapters: auth and push-token storage (swap it for another backend) |
| [`app_push`](packages/app_push) | Backend-independent push notifications and token registration |
| [`app_push_fcm`](packages/app_push_fcm) | FCM/APNs delivery for `app_push` |
| [`app_notifications`](packages/app_notifications) | Local notifications |
| [`app_sheets`](packages/app_sheets) | Pages on sheets with three heights, a side panel on wide windows |
| [`app_onboarding`](packages/app_onboarding) | First-run and onboarding progress: a validated flow, persisted per device |
| [`app_desktop_update`](packages/app_desktop_update) | Update checks for desktop apps outside the stores, from a static HTTPS feed |

`packages/app_core` is the shared kernel (not optional). To opt in: add the
path dependency to `pubspec.yaml`, list the package's module in
`lib/di/injection.dart`, and regenerate. Vendor backends for analytics and
feature flags are deliberately not bundled: you choose them per app.

## Prune what you do not use

A new app rarely needs every optional package. Remove the rest:

```bash
fvm dart run tool/prune_packages.dart --list
fvm dart run tool/prune_packages.dart --keep app_analytics,app_update --dry-run
fvm dart run tool/prune_packages.dart --keep app_analytics,app_update
fvm flutter pub get
```

It deletes the other packages, their workspace entries and README rows, and
refuses (with the file that uses it) to remove a package the app or a kept
package still uses. `app_core` is always kept. Then update the package list
in `AGENTS.md`.

## Architecture and decisions

[`docs/architecture.md`](docs/architecture.md) has the diagrams (layers, error
flow, packages, startup, requests, sessions) and
[`docs/adr/`](docs/adr/README.md) records why each choice was made.

## Optional git hook

`fvm dart run tool/install_hooks.dart` makes git check formatting and the
analyzer before every commit in your clone (`git config --unset core.hooksPath`
turns it off). CI runs the same checks plus the tests.

## Quality gates

```bash
fvm dart format lib test integration_test packages tool
fvm dart fix --apply
fvm dart analyze --fatal-infos
fvm dart run bloc_tools:bloc lint .
fvm dart run tool/check_packages.dart          # app_core and every package, 100% each
fvm flutter test --coverage
fvm dart run tool/check_coverage.dart coverage/lcov.info 100 packages/
```

Coverage is required to be 100% for hand-written code. Anything excluded
(`// coverage:ignore-*`) carries a comment saying why, and is limited to
native calls that only run on a real device or desktop. CI runs all of this
plus a stale-codegen check, a headless end-to-end run and release builds for
every platform ([`ci.yml`](.github/workflows/ci.yml)).

Goldens are CI-mode (identical on every OS); after an intentional UI change:

```bash
fvm flutter test --update-goldens --tags golden
```

## Releasing

Push a version tag (`git tag v1.2.3 && git push origin v1.2.3`) and the
[release workflow](.github/workflows/release.yml) runs every check (secret
scan, tests, 100% coverage, end-to-end on Linux, Android and macOS), builds
signed obfuscated Android and iOS releases and attaches them to a GitHub
release; uploading to the stores is a separate, manual step. One-time setup
(signing keys, secrets): [`docs/releasing.md`](docs/releasing.md) and
`fvm dart run tool/setup_release.dart`.

To build one locally:

```bash
fvm dart run tool/build_release.dart --target appbundle --env production
```

It builds with the native flavor, the environment's config, `--obfuscate`
and `--split-debug-info`, and uploads symbols to Sentry when
`SENTRY_AUTH_TOKEN`, `SENTRY_ORG` and `SENTRY_PROJECT` are set. Android
release builds refuse to run without `android/key.properties`
(see `android/key.properties.example`); iOS is built unsigned and signed in
Xcode or CI. Secrets (keystore, passwords, tokens) never go in `config/*.json`
or git.

## Stored data versioning

Each store has a schema version, derived from its list of migrations in
`AppStorageNamespace`. Opening a store runs pending migrations; a store
written by a newer app version is refused instead of corrupted. To change a
feature's stored shape, append a migration (never edit a shipped one). Wire
strings (enum names on disk) are spelled out and pinned by tests.

## Platform notes

- iOS and macOS use native Liquid Glass views, which Flutter's test tools
  cannot tap: unit and golden tests exercise the Material branch, and the
  device integration test (`fvm flutter test integration_test -d macos`)
  covers the native one.
- If a macOS build fails on a precompiled module after an update of Sentry or
  Flutter, delete
  `build/macos/Build/Intermediates.noindex/SwiftExplicitPrecompiledModules`.
- Android needs version 8.0 (API 26), the minimum of `sentry_flutter`, and
  Java 17 to build. CI builds a debug APK: a release build needs the signing
  key.
- Web uses path URLs: rewrite unknown paths to `index.html` on your host.

## References

- [Resocoder DDD course](https://resocoder.com/flutter-firebase-ddd-course-1-domain-driven-design-principles/)
- [Very Good Ventures architecture](https://engineering.verygood.ventures/architecture/)
