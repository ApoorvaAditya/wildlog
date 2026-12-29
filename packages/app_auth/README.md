# app_auth

Authentication that does not depend on a backend. The app talks to
`AuthService`; an adapter ([`app_supabase`](../app_supabase) for Supabase)
implements it. Switching backend means registering another adapter: no screen
or bloc changes.

Optional: the app does not depend on this package until you opt in. Pure Dart,
100% test coverage enforced by `tool/check_packages.dart`.

## What it gives you

- **Validated credentials:** `AuthEmail`, `AuthPassword` (8 to 128 characters,
  nothing else required; never shown in failures or `toString`) and `UserId`.
- **`AuthState`**: `signedOut`, `signedIn(user)` or `recoveringPassword(user)`
  (the user followed a reset link): an exhaustive switch in the UI. The state
  is already restored from the previous session when the app starts, so there
  is no "loading" case.
- **`AuthFailure`**: `invalidCredentials`, `emailNotConfirmed`,
  `emailAlreadyRegistered`, `weakPassword`, `rateLimited`, `unavailable`,
  `notSignedIn`, `cancelled`, `failed`: every case needs a message.
- **`AuthService`**: `signUp`, `signInWithPassword`, `signInWithOAuth(provider)`
  (a closed `OAuthProvider` enum), `requestPasswordReset`, `updatePassword`,
  `signOut`, `state` and `states`. It never throws.
- **It is also the `AccessTokenProvider`:** the API client gets the current,
  refreshed token from it (or none when signed out).

## Using it

```dart
final auth = getIt<AuthService>();

// Screens follow the state.
BlocBuilder / StreamBuilder<AuthState>(stream: auth.states, ...) => switch (state) {
  AuthSignedOut() => const SignInPage(),
  AuthSignedIn(:final user) => HomePage(user: user),
  AuthRecoveringPassword() => const ChooseNewPasswordPage(),
};

// A form holds parsed values and enables Sign in only when both exist.
final result = await auth.signInWithPassword(email, password);
```

Wire the API client to it by registering the same instance as the token
provider (replace the template's `SecureStorageAccessTokenProvider`).

## Gating screens, refreshing tokens, signing out

The template ships inert defaults (`NoSessionStatus`, `NoTokenRefresher`,
`NoSessionExpiryListener`, an open `AuthRoutePolicy`). With an auth backend,
register these adapters instead:

```dart
@module
abstract class AuthWiringModule {
  @lazySingleton
  SessionStatus sessionStatus(AuthService auth) => AuthSessionStatus(auth);

  @lazySingleton
  TokenRefresher tokenRefresher(AuthService auth) =>
      AuthServiceTokenRefresher(auth);

  @lazySingleton
  SessionExpiryListener sessionExpiry(AuthService auth) =>
      SignOutSessionExpiryListener(auth);

  @lazySingleton
  AuthRoutePolicy authRoutePolicy() => AuthRoutePolicy.gated(
    signInLocation: const SignInRoute().location,
    homeLocation: const CounterRoute().location,
    publicLocations: {const AboutRoute().location},
  ).getOrElse(() => AuthRoutePolicy.open);
}
```

(and delete the template's default registrations). A 401 then renews the token
once, shared by every request that failed together, and retries; a rejected
refresh signs the user out and the router sends them to sign in. `refreshSession()`
on your adapter is what forces the renewal: return `AuthFailure.notSignedIn`
when the session is over and `AuthFailure.unavailable` when it may be tried
again later.

## Writing another adapter

Implement `AuthService` (and keep the session in `SecureStorage`, not plain
preferences). Map your backend's errors to `AuthFailure`, restore the session
before returning from your `@preResolve` factory so `state` is right at
startup, and never throw.
