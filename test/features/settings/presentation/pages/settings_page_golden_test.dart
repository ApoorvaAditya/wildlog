import 'package:alchemist/alchemist.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:template/features/settings/domain/entities/app_settings.dart';
import 'package:template/features/settings/domain/value_objects/theme_preference.dart';
import 'package:template/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:template/features/settings/presentation/pages/settings_page.dart';
import 'package:template/theme/app_theme.dart';

import '../../../../helpers/golden.dart';
import '../../helpers.dart';

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

class _MockOfflineBloc extends MockBloc<OfflineDataEvent, OfflineDataState>
    implements OfflineDataBloc;

OfflineDataBloc _idleOfflineBloc() {
  final bloc = _MockOfflineBloc();
  whenListen(
    bloc,
    const Stream<OfflineDataState>.empty(),
    initialState: const OfflineDataState.idle(),
  );
  return bloc;
}

Widget _page(
  AppSettings settings, {
  ThemeData? theme,
  TextDirection textDirection = TextDirection.ltr,
}) {
  final bloc = _MockSettingsBloc();
  whenListen(
    bloc,
    const Stream<SettingsState>.empty(),
    initialState: SettingsState.ready(settings),
  );
  return goldenScreen(
    MultiBlocProvider(
      providers: [
        BlocProvider<SettingsBloc>.value(value: bloc),
        BlocProvider<OfflineDataBloc>.value(value: _idleOfflineBloc()),
      ],
      child: const SettingsPage(),
    ),
    theme: theme,
    textDirection: textDirection,
  );
}

Future<void> main() async {
  await goldenTest(
    'SettingsPage',
    fileName: 'settings_page',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(
          name: 'defaults / light',
          child: _page(AppSettings.defaults),
        ),
        GoldenTestScenario.withTextScaleFactor(
          name: 'defaults / 2x text',
          textScaler: const TextScaler.linear(2),
          child: _page(AppSettings.defaults),
        ),
        GoldenTestScenario(
          name: 'defaults / right to left',
          child: _page(AppSettings.defaults, textDirection: TextDirection.rtl),
        ),
        GoldenTestScenario(
          name: 'dark + Español / dark',
          child: _page(
            AppSettings(theme: ThemePreference.dark, locale: languageOf('es')),
            theme: AppTheme.dark(),
          ),
        ),
      ],
    ),
  );
}
