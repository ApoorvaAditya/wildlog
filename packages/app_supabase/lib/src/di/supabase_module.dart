import 'package:app_auth/app_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

/// Marks this package as an injectable micro-package: code generation emits
/// `AppSupabasePackageModule`. It needs the app's `SecureStorage` and
/// `AppLogger` and an app-registered `SupabaseConfig`, so list it in
/// `externalPackageModulesAfter`.
///
/// It registers the `AuthService`. The service is also an
/// `AccessTokenProvider`, so replace the template's default
/// `SecureStorageAccessTokenProvider` registration with one that returns the
/// `AuthService` (see the package README).
@InjectableInit.microPackage()
void initSupabasePackage() {}

/// Exposes the Supabase REST client the adapters share.
@module
abstract class SupabaseClientModule {
  /// Depending on the `AuthService` guarantees Supabase is initialised before
  /// the client is read.
  @lazySingleton
  sb.PostgrestClient postgrest(AuthService auth) =>
      sb.Supabase.instance.client.rest;
}
