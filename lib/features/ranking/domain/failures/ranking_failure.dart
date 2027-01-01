import 'package:freezed_annotation/freezed_annotation.dart';

part 'ranking_failure.freezed.dart';

/// Every way reading or saving the ranking can fail.
@freezed
sealed class RankingFailure with _$RankingFailure {
  /// Local storage could not be read or written.
  const factory storage() = RankingStorageFailure;

  /// A stored ranking exists but cannot be understood.
  const factory corrupted() = RankingCorrupted;
}
