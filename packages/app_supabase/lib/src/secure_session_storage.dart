import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Keeps the Supabase session in the platform's secure storage (keychain,
/// keystore) instead of the plain preferences `supabase_flutter` uses by
/// default: the session holds the refresh token, which can mint new access
/// tokens.
///
/// Reads and writes never throw: storage that fails reads as "no session"
/// (the user signs in again), and a failed write only means the session does
/// not survive a restart.
final class SecureSessionStorage extends LocalStorage {
  /// Stores the session in the given secure storage.
  const new(this._secure);

  /// The secure-storage key of the session.
  static const String key = 'supabase/session';

  final SecureStorage _secure;

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> hasAccessToken() async => (await accessToken()) != null;

  @override
  Future<String?> accessToken() async =>
      (await _secure.read(key)).getOrElse((_) => const None()).toNullable();

  @override
  Future<void> persistSession(String persistSessionString) async {
    // A failed write only means the session does not survive a restart.
    final _ = await _secure.write(key, persistSessionString);
  }

  @override
  Future<void> removePersistedSession() async {
    // Nothing more can be done on failure; the next sign-in overwrites it.
    final _ = await _secure.delete(key);
  }
}

/// Secure-storage backing for the PKCE sign-in flow's temporary values (the
/// code verifier), which `gotrue` otherwise keeps in plain preferences.
final class SecureGotrueStorage extends GotrueAsyncStorage {
  /// Stores values in the given secure storage under a `supabase/` prefix.
  const new(this._secure);

  final SecureStorage _secure;

  static String _key(String key) => 'supabase/$key';

  @override
  Future<String?> getItem({required String key}) async =>
      (await _secure.read(_key(key)))
          .getOrElse((_) => const None())
          .toNullable();

  @override
  Future<void> setItem({required String key, required String value}) async {
    // On failure the sign-in that needed it fails and can be retried.
    final _ = await _secure.write(_key(key), value);
  }

  @override
  Future<void> removeItem({required String key}) async {
    final _ = await _secure.delete(_key(key));
  }
}
