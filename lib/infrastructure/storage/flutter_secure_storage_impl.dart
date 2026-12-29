import 'package:app_core/app_core.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// [SecureStorage] backed by `flutter_secure_storage` (Keychain on Apple
/// platforms, Keystore-encrypted storage on Android, libsecret on Linux,
/// DPAPI on Windows).
///
/// On web it uses WebCrypto + localStorage, which is **not** a secure
/// enclave: avoid long-lived secrets in web builds.
@LazySingleton(as: SecureStorage)
final class FlutterSecureStorageImpl implements SecureStorage {
  /// Wraps [_storage] (inject a mock in tests).
  new(this._storage);

  /// Production instance used by DI.
  ///
  /// macOS uses the legacy (non-data-protection) keychain: the data
  /// protection keychain needs the `keychain-access-groups` entitlement and a
  /// provisioning profile, which makes unsigned and open-source builds fail.
  /// Switch to `usesDataProtectionKeychain: true` (and add the entitlement) if
  /// the app shares keychain items with another app.
  @factoryMethod
  new create()
    : this(
        const FlutterSecureStorage(
          mOptions: MacOsOptions(usesDataProtectionKeychain: false),
        ),
      );

  final FlutterSecureStorage _storage;

  Future<Either<StorageFailure, T>> _guard<T>(Future<T> Function() run) =>
      TaskEither<StorageFailure, T>.tryCatch(
        run,
        (_, _) => const StorageFailure.unavailable(),
      ).run();

  @override
  Future<Either<StorageFailure, Option<String>>> read(String key) =>
      _guard(() async => Option.fromNullable(await _storage.read(key: key)));

  @override
  Future<Either<StorageFailure, Unit>> write(String key, String value) =>
      _guard(() async {
        await _storage.write(key: key, value: value);
        return unit;
      });

  @override
  Future<Either<StorageFailure, Unit>> delete(String key) => _guard(() async {
    await _storage.delete(key: key);
    return unit;
  });

  @override
  Future<Either<StorageFailure, Unit>> clear() => _guard(() async {
    await _storage.deleteAll();
    return unit;
  });
}
