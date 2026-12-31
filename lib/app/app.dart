import 'package:app_core/app_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/app/app_router.dart';
import 'package:wildlog/app/stream_refresh_listenable.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/di/injection.dart';
import 'package:wildlog/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:wildlog/features/settings/presentation/l10n/settings_presentation.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

/// Root widget: app-wide settings, theme, localization and routing.
class App extends HookWidget {
  /// Creates the app.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final session = useMemoized<SessionStatus>(getIt.call);
    // Whoever is signed in. The router (and with it every screen and bloc it
    // holds) is rebuilt when the user changes, so nothing of the previous
    // user's session lingers; app-wide settings above it stay.
    final changes = useMemoized(() => session.changes, [session]);
    final current = useStream(changes, initialData: session.state).data;
    final userKey = switch (current) {
      SessionSignedIn(:final user) => user.value,
      SessionSignedOut() || null => null,
    };
    // The router and what refreshes it live as long as the widget; hooks
    // dispose them.
    final refresh = useMemoized(
      () => StreamRefreshListenable(session.changes),
      [session],
    );
    useEffect(() => refresh.dispose, [refresh]);
    final router = useMemoized(
      () => createAppRouter(
        session: session,
        policy: getIt<AuthRoutePolicy>(),
        refreshListenable: refresh,
      ),
      [session, refresh, userKey],
    );
    useEffect(() => router.dispose, [router]);
    return BlocProvider(
      create: (_) => getIt<SettingsBloc>()..add(const SettingsEvent.started()),
      child: BlocListener<SettingsBloc, SettingsState>(
        // The native splash stays up (see bootstrap) until settings are ready,
        // so the first visible frame already has the user's theme and language.
        listenWhen: (previous, current) => switch ((previous, current)) {
          (SettingsInitial(), SettingsReady()) => true,
          _ => false,
        },
        listener: (_, _) => FlutterNativeSplash.remove(),
        child: BlocBuilder<SettingsBloc, SettingsState>(
          // Failures are reported by the settings page; the app only rebuilds
          // when the settings themselves change.
          buildWhen: (previous, current) => switch ((previous, current)) {
            (
              SettingsReady(settings: final a),
              SettingsReady(settings: final b),
            ) =>
              a != b,
            _ => true,
          },
          builder: (context, state) => switch (state) {
            // Hidden behind the native splash; settings load in milliseconds.
            SettingsInitial() => const SizedBox.shrink(),
            SettingsReady(:final settings) => MaterialApp.router(
              onGenerateTitle: (context) => context.l10n.appTitle,
              theme: AppTheme.light(),
              darkTheme: AppTheme.dark(),
              highContrastTheme: AppTheme.highContrastLight(),
              highContrastDarkTheme: AppTheme.highContrastDark(),
              themeMode: settings.theme.themeMode,
              locale: settings.locale.locale,
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              routerConfig: router,
              // Nothing shows through to the window, even between screens.
              builder: (context, child) =>
                  ContourBackdrop(child: child ?? const SizedBox.shrink()),
            ),
          },
        ),
      ),
    );
  }
}
