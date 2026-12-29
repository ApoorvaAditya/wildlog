# app_supabase

Supabase adapters for the template's backend-independent interfaces:

- **`SupabaseAuthService`** implements [`AuthService`](../app_auth) over Supabase
  Auth, with the session kept in the platform's **secure storage** (keychain,
  keystore), not the plain preferences `supabase_flutter` uses by default.
- **`SupabasePushTokenRegistrar`** implements
  [`PushTokenRegistrar`](../app_push) with database functions that let a user
  touch only their own device tokens.

Nothing else in the app knows about Supabase, so replacing it means writing
another adapter for the same interfaces.

Optional: the app does not depend on this package until you opt in. 100% test
coverage enforced by `tool/check_packages.dart`.

## Why Supabase (and self-hosting)

It gives Postgres, auth, storage and realtime behind one API, you can self-host
it with no project limit (the hosted free tier allows two active projects that
pause when idle), and your data stays in plain Postgres. The cost of
self-hosting is running the Docker stack yourself. Check the hosted plan's
current limits on Supabase's pricing page before relying on them.

## Set up

1. **Project:** create a Supabase project (hosted, or self-hosted from the
   Supabase docker setup). Enable the email provider and, for social sign-in,
   the providers you want, with your app's redirect URL allow-listed.
2. **Database:** apply `supabase/migrations/20250101000000_auth_and_push.sql`
   (`supabase db push`, or paste it into the SQL editor). It creates the
   `device_tokens` table with Row Level Security, `register_device_token` /
   `unregister_device_token`, and `delete_my_account`.
3. **Config:** put the project URL and the **publishable (anon) key** in
   `config/<env>.json` (public by design, compiled into the app; Row Level
   Security protects the data). **Never** put the `service_role` / secret key
   there: `SupabaseConfig` refuses it (and any `sb_secret_...` key).
   ```json
   { "SUPABASE_URL": "https://xyz.supabase.co", "SUPABASE_PUBLISHABLE_KEY": "..." }
   ```
4. **Register what the app knows** and replace the default token provider:
   ```dart
   @module
   abstract class SupabaseSettingsModule {
     @lazySingleton
     SupabaseConfig get supabaseConfig => SupabaseConfig.create(
       url: const String.fromEnvironment('SUPABASE_URL'),
       publishableKey: const String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY'),
       authRedirect: const Some('myapp://auth-callback'),
     ).getOrElse((f) => throw StateError('invalid Supabase config: $f'));

     // The AuthService is the AccessTokenProvider (delete the template's
     // SecureStorageAccessTokenProvider registration).
     @lazySingleton
     AccessTokenProvider accessTokenProvider(AuthService auth) => auth;
   }
   ```
5. List `AppSupabasePackageModule` in `externalPackageModulesAfter`, then build.
   Supabase is initialised once, before `runApp`, and the previous session is
   restored, so `AuthService.state` is right from the first frame.

## Auth notes

- Sign-up with email confirmation turned on returns
  `SignUpOutcome.confirmationRequired`; an address that already has an account
  is reported as `emailAlreadyRegistered`.
- Social sign-in and password-reset links return through the **deep link** in
  `authRedirect` (`app_deep_links` helps: allow-list the scheme and route the
  link). After a reset link the state is `recoveringPassword`; show a "choose a
  new password" screen and call `updatePassword`.
- A token refresh is not announced as a new sign-in; the access token you get
  from `accessToken()` is refreshed first if it expired.

## Push notes

`PushRegistration` (from `app_push`) calls the registrar when a user is signed
in. **Sending** is your server's job: a Supabase Edge Function or a database
webhook reads `device_tokens` for the target user and calls FCM's HTTP v1 API
with a Google service-account credential kept in Edge Function **secrets**
(never in the app). Remove tokens FCM reports as unregistered.

## Account deletion

`delete_my_account()` (in the migration) deletes the signed-in user; rows that
reference `auth.users` with `on delete cascade` go with it. Wire it to
`app_privacy`:

```dart
final class SupabaseAccountDeleter implements RemoteAccountDeleter {
  const SupabaseAccountDeleter(this._rest);
  final PostgrestClient _rest;

  @override
  Future<Either<DeletionFailure, Unit>> deleteRemoteAccount() async {
    try {
      await _rest.rpc<void>('delete_my_account');
      return right(unit);
    } on PostgrestException {
      return left(const DeletionFailure.failed());
    } on Object {
      return left(const DeletionFailure.unavailable());
    }
  }
}
```

## Local development

`supabase start` runs the stack locally; use `http://localhost:54321` (or
`10.0.2.2` from the Android emulator) as the URL. Plain `http` is accepted only
for those local hosts.
