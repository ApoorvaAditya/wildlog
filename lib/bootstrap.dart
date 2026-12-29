import 'dart:async';
import 'dart:ui';

import 'package:app_core/app_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:fpdart/fpdart.dart';
import 'package:logger/logger.dart';
import 'package:template/app/error_screen.dart';
import 'package:template/app/startup_error_app.dart';
import 'package:template/config/app_config.dart';
import 'package:template/config/config_failure.dart';
import 'package:template/di/injection.dart';
import 'package:template/infrastructure/logging/console_app_logger.dart';

/// Composition root. Everything that must happen before the first frame
/// lives here, in order:
///
/// 1. Bind Flutter, keep the native splash up, install global error
///    handlers, pick the web URL strategy.
/// 2. Validate the build-time `AppConfig` (see `config/README.md`).
/// 3. `configureDependencies()` — registers every `@injectable` class and
///    awaits all `@preResolve` setup (app info, crash reporting, storage,
///    opening boxes, ...).
///    New async initialisation belongs in an injectable module or a
///    `@PostConstruct(preResolve: true)` method, not here.
/// 4. Run [builder]'s app, or [StartupErrorApp] if step 2 or 3 failed.
///
/// [loadConfig] and [configure] default to the real thing; tests pass fakes to
/// exercise the failure paths.
Future<void> bootstrap(
  Widget Function() builder, {
  Either<ConfigFailure, AppConfig> Function() loadConfig =
      AppConfig.fromEnvironment,
  Future<void> Function(AppConfig config) configure = configureDependencies,
}) async {
  final binding = WidgetsFlutterBinding.ensureInitialized();
  // Keep the native launch screen up until the app's first meaningful frame
  // (the App root removes it once settings are loaded).
  FlutterNativeSplash.preserve(widgetsBinding: binding);
  // Web: `/counter` instead of `/#/counter`. No-op on other platforms.
  // The web host must rewrite unknown paths to `index.html`.
  usePathUrlStrategy();

  // Release builds replace the grey error box with a short localized message.
  installErrorScreen(showDetails: showErrorDetails);

  // Console-only on purpose: when crash reporting is configured, its SDK
  // captures uncaught errors itself (and then calls these handlers), so
  // routing them through the reporting logger would report them twice.
  // The environment is not known yet (config may be what failed), so it
  // writes readable debug lines; scrubbed like every other logger.
  final AppLogger console = ScrubbingAppLogger(
    ConsoleAppLogger(
      Logger(filter: ProductionFilter(), level: Level.trace),
      const LogPolicy(minimumLevel: LogLevel.debug, format: LogFormat.readable),
      const SystemClock(),
      UniqueId.generate(SecureRandomSource()),
    ),
  );

  FlutterError.onError = (details) => console.error(
    'Flutter framework error',
    error: details.exception,
    stackTrace: details.stack,
  );
  PlatformDispatcher.instance.onError = (error, stackTrace) {
    console.error('Uncaught error', error: error, stackTrace: stackTrace);
    return true;
  };

  final AppConfig config;
  switch (loadConfig()) {
    case Left(value: final failure):
      console.error('Invalid build configuration: $failure');
      FlutterNativeSplash.remove();
      runApp(const StartupErrorApp());
      return;
    case Right(value: final valid):
      config = valid;
  }

  try {
    await configure(config);
  } on Object catch (error, stackTrace) {
    console.error('Bootstrap failed', error: error, stackTrace: stackTrace);
    FlutterNativeSplash.remove();
    runApp(const StartupErrorApp());
    return;
  }

  Bloc.observer = _AppBlocObserver(getIt<AppLogger>());
  runApp(builder());
}

/// Logs every bloc error so nothing fails silently.
final class _AppBlocObserver extends BlocObserver {
  new(this._logger);

  final AppLogger _logger;

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    _logger.error(
      '${bloc.runtimeType} error',
      error: error,
      stackTrace: stackTrace,
    );
    super.onError(bloc, error, stackTrace);
  }
}
