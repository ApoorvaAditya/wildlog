part of 'settings_bloc.dart';

/// State of [SettingsBloc].
@freezed
sealed class SettingsState with _$SettingsState {
  /// Settings have not been loaded yet (only before the first frame).
  const factory initial() = SettingsInitial;

  /// Valid [settings] are in effect. [failure] holds the last failed
  /// operation, if any, for the UI to report.
  const factory ready(
    AppSettings settings, {
    @Default(None()) Option<SettingsFailure> failure,
  }) = SettingsReady;
}
