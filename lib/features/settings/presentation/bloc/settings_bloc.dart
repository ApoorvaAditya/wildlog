import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:template/features/settings/application/get_settings.dart';
import 'package:template/features/settings/application/update_locale_preference.dart';
import 'package:template/features/settings/application/update_theme_preference.dart';
import 'package:template/features/settings/domain/entities/app_settings.dart';
import 'package:template/features/settings/domain/failures/settings_failure.dart';
import 'package:template/features/settings/domain/value_objects/locale_preference.dart';
import 'package:template/features/settings/domain/value_objects/theme_preference.dart';

part 'settings_bloc.freezed.dart';
part 'settings_event.dart';
part 'settings_state.dart';

/// App-wide settings. Provided above `MaterialApp` so theme and language
/// apply everywhere.
///
/// Once loaded it is always [SettingsReady] with valid settings: a failure
/// keeps the last good (or default) settings and exposes the failure for the
/// UI to report, so a storage problem never blocks the app.
@injectable
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  /// Creates the bloc. Dispatch [SettingsEvent.started] to load settings.
  new(
    this._getSettings,
    this._updateThemePreference,
    this._updateLocalePreference,
  ) : super(const SettingsState.initial()) {
    on<SettingsEvent>(_onEvent, transformer: sequential());
  }

  final GetSettings _getSettings;
  final UpdateThemePreference _updateThemePreference;
  final UpdateLocalePreference _updateLocalePreference;

  AppSettings get _current => switch (state) {
    SettingsInitial() => AppSettings.defaults,
    SettingsReady(:final settings) => settings,
  };

  Future<void> _onEvent(SettingsEvent event, Emitter<SettingsState> emit) =>
      switch (event) {
        SettingsStarted() => _apply(_getSettings(const NoParams()), emit),
        SettingsThemeChanged(:final theme) => _apply(
          _updateThemePreference(theme),
          emit,
        ),
        SettingsLocaleChanged(:final locale) => _apply(
          _updateLocalePreference(locale),
          emit,
        ),
      };

  Future<void> _apply(
    Future<Either<SettingsFailure, AppSettings>> result,
    Emitter<SettingsState> emit,
  ) async {
    final previous = _current;
    emit(
      (await result).match(
        (failure) => SettingsState.ready(previous, failure: Some(failure)),
        SettingsState.ready,
      ),
    );
  }
}
