import 'package:app_core/src/storage/storage_failure.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

/// One isolated, local, unencrypted key-value store (e.g. one per feature).
///
/// Obtain instances from `KeyValueStorageFactory.open`; they are ready to use
/// and never need further setup. Data sources depend on this interface only,
/// so the backing technology can be swapped without touching them.
///
/// Not for secrets: tokens and credentials belong in secure storage.
///
/// Never throws: an I/O error is a [StorageFailure], so every caller has to
/// decide what a failed read or write means for it.
abstract interface class KeyValueStorage {
  /// The value stored under [key], or `None` when absent.
  @useResult
  Future<Either<StorageFailure, Option<String>>> read(String key);

  /// Stores [value] under [key], replacing any previous value.
  @useResult
  Future<Either<StorageFailure, Unit>> write(String key, String value);

  /// Removes [key]. Succeeds when it is absent.
  @useResult
  Future<Either<StorageFailure, Unit>> delete(String key);

  /// Removes every key in this store.
  @useResult
  Future<Either<StorageFailure, Unit>> clear();
}
