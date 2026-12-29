import 'package:app_core/src/config/app_environment.dart';
import 'package:app_core/src/logging/log_level.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'log_policy.freezed.dart';

/// How log lines are written.
enum LogFormat {
  /// Coloured, human-friendly lines for a developer's terminal.
  readable,

  /// One JSON object per line, for collectors and `grep`/`jq`.
  json,
}

/// What the console sink writes: the lowest level that is shown and the
/// format. Chosen per environment by [LogPolicy.forEnvironment].
///
/// The policy only gates the console. Errors and warnings always reach the
/// crash reporter, whatever the environment.
@freezed
abstract class LogPolicy with _$LogPolicy {
  /// Creates a policy.
  const factory({required LogLevel minimumLevel, required LogFormat format}) =
      _LogPolicy;

  /// Development is chatty and readable; staging adds structure; production
  /// keeps the console quiet (warnings and errors only).
  factory forEnvironment(AppEnvironment environment) => switch (environment) {
    AppEnvironment.development => const LogPolicy(
      minimumLevel: LogLevel.debug,
      format: LogFormat.readable,
    ),
    AppEnvironment.staging => const LogPolicy(
      minimumLevel: LogLevel.info,
      format: LogFormat.json,
    ),
    AppEnvironment.production => const LogPolicy(
      minimumLevel: LogLevel.warning,
      format: LogFormat.json,
    ),
  };
}
