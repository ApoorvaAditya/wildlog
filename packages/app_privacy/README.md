# app_privacy

Versioned **consent that defaults to "no"**, and an **account-deletion flow**
that cannot skip confirmation. Pure Dart; the app wires it to its UI and
backend.

Optional: the app does not depend on this package until you opt in. 100% test
coverage is enforced by `tool/check_packages.dart`. See also
[`docs/store/compliance_checklist.md`](../../docs/store/compliance_checklist.md)
and the Apple privacy manifest template next to it.

## Opt in

1. Add `app_privacy: {path: packages/app_privacy}` to the app's `pubspec.yaml`.
2. Register what only the app knows:
   ```dart
   @module
   abstract class PrivacySettingsModule {
     @lazySingleton
     ConsentPolicy get consentPolicy => ConsentPolicy.create(
       purposes: [ConsentPurpose.analytics, ConsentPurpose.crashReporting],
       version: 1, // raise it when your privacy text changes
     ).getOrElse((f) => throw StateError('invalid consent policy: $f'));

     @lazySingleton
     RemoteAccountDeleter get remoteAccountDeleter => MyBackendAccountDeleter(...);
   }
   ```
   `LocalDataEraser` is already registered by the template
   (`lib/infrastructure/storage/data_erasure_module.dart`).
3. List the module in `lib/di/injection.dart`:
   `externalPackageModulesAfter: [ExternalModule(AppPrivacyPackageModule)]`
4. `fvm dart run build_runner build --workspace` (stop the watcher first).

## Consent

- `ConsentService.snapshot.allows(purpose)` is true **only** after the user
  explicitly agreed under the current policy version. Never asked, refused,
  and decided under an older version all mean "no".
- `snapshot.needsPrompt` says when to show your consent screen (some purpose
  was never asked, or the policy version was raised).
- `record({purpose: true/false})` saves decisions with a timestamp and the
  policy version (kept as proof of consent); `withdrawAll()` records refusals.
  Purposes the policy does not ask about are refused with a failure.
- Stored decisions that cannot be read are treated as "not asked": consent is
  never assumed.
- Gate your SDKs on it, for example only call `AnalyticsService.track` (or
  start Sentry) when `allows(ConsentPurpose.analytics)` /
  `crashReporting`.

## Account deletion

`AccountDeletionFlow.delete(DeletionConfirmation)`:

1. `DeletionConfirmation.create(typed:, expected:)` is `Some` only when the
   user typed the phrase you asked for, so a deletion cannot be triggered
   without a deliberate step.
2. The **server account is deleted first** through your `RemoteAccountDeleter`
   (it needs the session). On failure (`unavailable`,
   `reauthenticationRequired`, `failed`) nothing local is touched and the user
   can retry.
3. Then `LocalDataEraser` clears local data. If some cannot be removed, the
   result is `DeletionResult.deletedLocalDataRemains` (logged), not a failure:
   the account is gone.

When you opt in to a package with its own store (`StorePromptsNamespace`,
`BiometricsNamespace`, `PrivacyNamespace`), add its namespaces to
`DataErasureModule` so they are erased too.
