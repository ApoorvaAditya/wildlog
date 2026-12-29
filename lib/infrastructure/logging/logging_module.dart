import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart' as pkg;
import 'package:template/config/app_config.dart';
import 'package:template/infrastructure/logging/console_app_logger.dart';
import 'package:template/infrastructure/logging/crash_reporting_app_logger.dart';

/// Wires the app's [AppLogger].
///
/// Order matters, outermost first: `ScrubbingAppLogger` (so nothing downstream
/// ever sees raw personal data), then `CrashReportingAppLogger` (errors and
/// warnings always reach the reporter), then `ConsoleAppLogger` (the only part
/// the environment's [LogPolicy] gates).
@module
abstract class LoggingModule {
  /// What the console shows, chosen from the build's environment.
  @lazySingleton
  LogPolicy logPolicy(AppConfig config) =>
      LogPolicy.forEnvironment(config.environment);

  /// The app-wide logger.
  @lazySingleton
  AppLogger appLogger(
    CrashReporter reporter,
    LogPolicy policy,
    Clock clock,
    IdGenerator ids,
  ) => ScrubbingAppLogger(
    CrashReportingAppLogger(
      ConsoleAppLogger(
        pkg.Logger(
          // `ProductionFilter` (not the default `DevelopmentFilter`, which
          // silences release builds): the policy above decides what shows.
          filter: pkg.ProductionFilter(),
          level: pkg.Level.trace,
          printer: switch (policy.format) {
            LogFormat.readable => pkg.PrettyPrinter(methodCount: 0),
            LogFormat.json => JsonLinePrinter(),
          },
        ),
        policy,
        clock,
        ids.next(),
      ),
      reporter,
    ),
  );
}
