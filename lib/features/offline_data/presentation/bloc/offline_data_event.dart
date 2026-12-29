part of 'offline_data_bloc.dart';

/// What the user can ask of the offline data screen.
@freezed
sealed class OfflineDataEvent with _$OfflineDataEvent {
  /// The user pressed "clear offline data".
  const factory clearPressed() = OfflineDataClearPressed;
}
