import 'package:freezed_annotation/freezed_annotation.dart';

part 'park_failure.freezed.dart';

/// Every way loading parks or saving progress can fail.
@freezed
sealed class ParkFailure with _$ParkFailure {
  /// The park data file could not be read.
  const factory catalogUnavailable() = ParkCatalogUnavailable;

  /// The park data file was read but holds no valid park.
  const factory catalogCorrupted() = ParkCatalogCorrupted;

  /// Local storage could not be read or written.
  const factory storage() = ParkStorageFailure;

  /// Stored progress exists but cannot be understood.
  const factory corruptedProgress() = ParkCorruptedProgress;
}
