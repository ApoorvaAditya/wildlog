import 'package:app_core/src/storage/key_value_storage.dart';
import 'package:app_core/src/storage/storage_namespace.dart';

/// Opens isolated [KeyValueStorage]s, one per [StorageNamespace], already
/// migrated to the namespace's current schema version (`migrateStorage`).
///
/// An instance is always ready: implementations do their engine setup in
/// the async constructor that creates them (see `HiveKeyValueStorageFactory`),
/// so "used before initialised" cannot be represented. Feature data modules
/// call [open] while the DI container starts, before `runApp`.
abstract interface class KeyValueStorageFactory {
  /// Opens (or returns the already-open) store for [namespace].
  Future<KeyValueStorage> open(StorageNamespace namespace);
}
