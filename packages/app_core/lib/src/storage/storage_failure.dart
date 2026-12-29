import 'package:freezed_annotation/freezed_annotation.dart';

part 'storage_failure.freezed.dart';

/// Why reading or writing local data failed.
@freezed
sealed class StorageFailure with _$StorageFailure {
  /// The storage could not be reached (I/O error, locked or full disk, the
  /// keychain is unavailable).
  const factory unavailable() = StorageUnavailable;

  /// Something is stored but cannot be understood (invalid JSON, wrong
  /// shape).
  const factory corrupted() = StorageCorrupted;
}

/// Why a store could not be brought to its current schema version.
@freezed
sealed class StorageMigrationFailure with _$StorageMigrationFailure {
  /// The store was written by a **newer** app version than this one.
  /// Opening it could corrupt data an older shape cannot represent.
  const factory unsupportedVersion({required int found, required int known}) =
      UnsupportedStorageVersion;

  /// The version marker is not a positive integer.
  const factory invalidVersion(String raw) = InvalidStorageVersion;

  /// Reading or writing the store failed while migrating.
  const factory storage(StorageFailure failure) = MigrationStorageFailure;
}
