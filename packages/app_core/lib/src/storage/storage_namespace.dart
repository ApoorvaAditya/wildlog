import 'package:app_core/src/storage/key_value_storage.dart';
import 'package:app_core/src/storage/storage_failure.dart';
import 'package:app_core/src/storage/storage_scope.dart';
import 'package:fpdart/fpdart.dart';

/// Upgrades one store's data by exactly one schema version.
///
/// Must be **idempotent** (it can run again if a later step or the version
/// write fails) and must cope with an empty store (a fresh install runs every
/// migration on nothing).
typedef StorageMigration = Future<Either<StorageFailure, Unit>> Function(
  KeyValueStorage storage,
);

/// Identifies one isolated `KeyValueStorage` and how its data evolves.
///
/// Implement it with an **enum** so the set of namespaces is closed and
/// duplicate-free at compile time. Spell the store names out (never `name`):
/// they name files on disk, so renaming an enum value must not orphan users'
/// data, and obfuscation must not change them.
///
/// ```dart
/// enum AppStorageNamespace implements StorageNamespace {
///   counter,
///   settings;
///
///   @override
///   String get storageName => switch (this) {
///     counter => 'counter',
///     settings => 'settings',
///   };
///
///   @override
///   StorageScope get scope => switch (this) {
///     counter => StorageScope.user,
///     settings => StorageScope.device,
///   };
///
///   @override
///   List<StorageMigration> get migrations => switch (this) {
///     counter => const [],
///     settings => [migrateSettingsV1ToV2], // data written by app v1.x
///   };
/// }
/// ```
///
/// Optional packages use their own enum and prefix names with the package
/// name (e.g. `analytics_queue`) so they never collide with the app's.
abstract interface class StorageNamespace {
  /// Name of the underlying store (e.g. the Hive box). Lowercase
  /// `snake_case`, fixed forever once shipped.
  String get storageName;

  /// Whose data this store holds: kept when the user signs out
  /// ([StorageScope.device]) or erased then ([StorageScope.user]). Switch over
  /// it exhaustively.
  StorageScope get scope;

  /// Migrations in order: `migrations[0]` upgrades version 1 to 2,
  /// `migrations[1]` upgrades 2 to 3, and so on. Empty while the data is still
  /// at version 1. Never edit or remove a shipped migration; append.
  List<StorageMigration> get migrations;
}

/// The schema version of a [StorageNamespace], derived from its migrations so
/// the two can never disagree.
extension StorageNamespaceVersion on StorageNamespace {
  /// The current schema version: 1 plus the number of migrations.
  int get schemaVersion => migrations.length + 1;
}
