import 'package:freezed_annotation/freezed_annotation.dart';

part 'visit_failure.freezed.dart';

/// Every way reading or saving visits can fail.
@freezed
sealed class VisitFailure with _$VisitFailure {
  /// Local storage could not be read or written.
  const factory storage() = VisitStorageFailure;

  /// Stored visits exist but cannot be understood.
  const factory corruptedData() = VisitCorruptedData;

  /// The visit to change or delete is not stored.
  const factory notFound() = VisitNotFound;
}
