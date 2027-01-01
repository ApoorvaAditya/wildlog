import 'package:freezed_annotation/freezed_annotation.dart';

part 'plan_failure.freezed.dart';

/// Every way reading or saving a plan can fail.
@freezed
sealed class PlanFailure with _$PlanFailure {
  /// Local storage could not be read or written.
  const factory storage() = PlanStorageFailure;

  /// Stored plans exist but cannot be understood.
  const factory corrupted() = PlanCorrupted;
}
