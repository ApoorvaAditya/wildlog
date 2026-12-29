# app_analytics

Analytics interface: validated events and user ids, privacy-safe by default.

Optional: the app does not depend on this package until you opt in.
Pure interfaces, validated values and a default implementation; 100% test
coverage is enforced by `tool/check_packages.dart`.

## Opt in

1. Add the dependency to the app's `pubspec.yaml`:
   ```yaml
   dependencies:
     app_analytics:
       path: packages/app_analytics
   ```
2. List the package module in `lib/di/injection.dart`:
   ```dart
   @InjectableInit(
     ignoreUnregisteredTypes: [AppConfig],
     externalPackageModulesBefore: [ExternalModule(AppAnalyticsPackageModule)],
   )
   ```
   (`import 'package:app_analytics/app_analytics.dart';`)
3. `fvm dart run build_runner build --workspace` (stop the watcher first).

## What it gives you

- `AnalyticsService` (`track`, `setUserId`): the only analytics type feature
  code sees.
- `AnalyticsEvent` and `AnalyticsUserId` are validated values: a malformed
  event name or an empty user id cannot be constructed.
- `NoOpAnalytics` (default) and `LoggingAnalytics` (logs event names only, never
  parameters, through `AppLogger`).

No vendor SDK is bundled. Add a backend by implementing `AnalyticsService` in
the app and registering it `@Environment('production')`. Pick the backend with
the pros and cons in the project README discussion; never send personal data
and ask for consent where the law requires it.
