part of 'offline_data_bloc.dart';

/// Where clearing the offline data stands.
@freezed
sealed class OfflineDataState with _$OfflineDataState {
  /// Nothing requested yet (or a new request can be made).
  const factory idle() = OfflineDataIdle;

  /// Clearing.
  const factory clearing() = OfflineDataClearing;

  /// Every saved copy is gone.
  const factory cleared() = OfflineDataCleared;

  /// Some copies could not be removed; the user can try again.
  const factory failed() = OfflineDataFailed;
}
