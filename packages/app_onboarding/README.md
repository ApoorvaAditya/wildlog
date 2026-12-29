# app_onboarding

First-run and onboarding progress: which steps of a welcome flow this
installation has finished.

Optional: the app does not depend on this package until you opt in. 100% test
coverage is enforced by `tool/check_packages.dart`.

## What it gives you

- **`OnboardingStepId`**: a validated step name (`welcome`, `notifications`,
  `whats_new_1_2`). Names are stored on disk: never rename a shipped one.
- **`OnboardingFlow`**: the ordered steps. At least one, none twice.
- **`OnboardingStatus`**: `pending(next, done, total)` or `complete`. A screen
  cannot be "pending" with nothing to show.
- **`OnboardingService`**: `status`, `statuses`, `finish(step)`, `restart()`.
  Its state is known when the app starts, so there is no loading state.

## Opt in

1. Add the dependency to the app's `pubspec.yaml`:
   ```yaml
   dependencies:
     app_onboarding:
       path: packages/app_onboarding
   ```
2. Register your flow, in an app module:
   ```dart
   @module
   abstract class OnboardingFlowModule {
     @lazySingleton
     OnboardingFlow onboardingFlow() => OnboardingFlow.create([
       for (final id in ['welcome', 'notifications'])
         OnboardingStepId.create(id).getOrElse((f) => throw StateError('$f')),
     ]).getOrElse((f) => throw StateError('$f'));
   }
   ```
3. List `AppOnboardingPackageModule` in `externalPackageModulesAfter` in
   `lib/di/injection.dart`, then `fvm dart run build_runner build --workspace`.

## Using it

Show the screen for `service.status`'s `next` step; when the person finishes
it, `await service.finish(step)` (the result is an `Either`: decide what a
failed save means; the usual answer is to carry on). Combine it with
`AuthRoutePolicy` in the router's `redirect` if first run comes before sign-in.

To show something new in a later release, add a step with a new name at the end
of the flow: people who finished the earlier steps are asked only for the new
one. "Show the tour again" is `restart()`.

## Notes

- The progress is stored per device (`StorageScope.device`): signing out does
  not show the welcome screens again.
- Progress that cannot be read or understood counts as "nothing finished": the
  steps are shown again, which is never worse than locking someone out.
