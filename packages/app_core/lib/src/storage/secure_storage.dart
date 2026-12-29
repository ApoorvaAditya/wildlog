import 'package:app_core/src/storage/storage_failure.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

/// Encrypted key-value storage for secrets (tokens, credentials, keys).
///
/// Backed by the platform keystore (Keychain, Android Keystore, ...).
/// Use `KeyValueStorage` for everything that is not secret: secure storage is
/// slower and some platforms limit its size.
///
/// Never throws: a keychain that cannot be reached is a [StorageFailure].
abstract interface class SecureStorage {
  /// The secret stored under [key], or `None` when absent.
  @useResult
  Future<Either<StorageFailure, Option<String>>> read(String key);

  /// Stores [value] under [key], replacing any previous value.
  @useResult
  Future<Either<StorageFailure, Unit>> write(String key, String value);

  /// Removes [key]. Succeeds when it is absent.
  @useResult
  Future<Either<StorageFailure, Unit>> delete(String key);

  /// Removes every secret stored by the app (e.g. on sign-out).
  @useResult
  Future<Either<StorageFailure, Unit>> clear();
}
