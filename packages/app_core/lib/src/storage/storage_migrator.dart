import 'package:app_core/src/storage/key_value_storage.dart';
import 'package:app_core/src/storage/storage_failure.dart';
import 'package:app_core/src/storage/storage_namespace.dart';
import 'package:fpdart/fpdart.dart';

/// Reserved key holding a store's schema version. Keys starting with `__`
/// belong to the storage layer; features must not use them.
const String storageSchemaVersionKey = '__schema_version';

/// Brings [storage] up to [namespace]'s current schema version.
///
/// - Stores without a marker (fresh installs, and data written before
///   versioning existed) are at version 1.
/// - Pending migrations run in order; the marker is written only after all of
///   them succeeded, so a failure leaves the store retryable.
/// - A marker newer than the app is `UnsupportedStorageVersion`; an unreadable
///   one is `InvalidStorageVersion`; I/O trouble is `MigrationStorageFailure`.
Future<Either<StorageMigrationFailure, Unit>> migrateStorage(
  StorageNamespace namespace,
  KeyValueStorage storage,
) async {
  final current = namespace.schemaVersion;
  final read = await storage.read(storageSchemaVersionKey);
  if (read case Left(:final value)) {
    return left(StorageMigrationFailure.storage(value));
  }
  final marker = read.getOrElse((_) => const None());
  final int stored;
  switch (marker) {
    case None():
      stored = 1;
    case Some(:final value):
      final parsed = int.tryParse(value);
      if (parsed == null || parsed < 1) {
        return left(StorageMigrationFailure.invalidVersion(value));
      }
      stored = parsed;
  }

  if (stored > current) {
    return left(
      StorageMigrationFailure.unsupportedVersion(found: stored, known: current),
    );
  }
  final migrations = namespace.migrations;
  for (var from = stored; from < current; from++) {
    final migrated = await migrations[from - 1](storage);
    if (migrated case Left(:final value)) {
      return left(StorageMigrationFailure.storage(value));
    }
  }
  if (marker.isNone() || stored != current) {
    final written = await storage.write(storageSchemaVersionKey, '$current');
    if (written case Left(:final value)) {
      return left(StorageMigrationFailure.storage(value));
    }
  }
  return right(unit);
}
