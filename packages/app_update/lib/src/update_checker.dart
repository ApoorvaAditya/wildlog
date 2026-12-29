import 'package:app_core/app_core.dart';
import 'package:app_update/src/update_failure.dart';
import 'package:app_update/src/update_policy.dart';
import 'package:app_update/src/update_status.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:upgrader/upgrader.dart';

/// Looks up where the installed app stands against the store. Never throws.
abstract interface class UpdateChecker {
  /// Asks the store again and reports the result.
  Future<UpdateStatus> check();

  /// Opens the app's store page; a failure when there is none or it cannot
  /// be opened.
  @useResult
  Future<Either<UpdateFailure, Unit>> openStore();
}

/// [UpdateChecker] backed by `upgrader` (App Store lookup on iOS and macOS,
/// Play Store listing on Android; other platforms report
/// `UpdateStatus.unknown`).
///
/// Registered as itself; the module also exposes it as an [UpdateChecker].
///
/// Typestate: obtained only through [start], so an uninitialised checker does
/// not exist.
@singleton
final class UpgraderUpdateChecker implements UpdateChecker {
  const new _(this.upgrader);

  /// Builds an `Upgrader` from [policy], initialises it (never throwing: a
  /// failed lookup just means `UpdateStatus.unknown`) and returns the
  /// checker.
  @factoryMethod
  @preResolve
  static Future<UpgraderUpdateChecker> start(UpdatePolicy policy) => startWith(
    Upgrader(
      durationUntilAlertAgain: policy.snooze,
      minAppVersion: policy.minimumVersion.map((v) => '$v').toNullable(),
    ),
  );

  /// Initialises a prepared [upgrader] (tests, custom stores).
  @visibleForTesting
  static Future<UpgraderUpdateChecker> startWith(Upgrader upgrader) async {
    try {
      await upgrader.initialize();
    } on Object {
      // Offline or an unexpected store response: status stays unknown.
    }
    return UpgraderUpdateChecker._(upgrader);
  }

  /// The configured `Upgrader`, used by `AppUpdateGate` to show the prompt.
  final Upgrader upgrader;

  @override
  Future<UpdateStatus> check() async {
    try {
      await upgrader.updateVersionInfo();
      return statusOf(upgrader);
    } on Object {
      return const UpdateStatus.unknown();
    }
  }

  @override
  Future<Either<UpdateFailure, Unit>> openStore() =>
      TaskEither<UpdateFailure, Unit>.tryCatch(() async {
        await upgrader.sendUserToAppStore();
        return unit;
      }, (_, _) => const UpdateFailure.unavailable()).run();

  /// The status `upgrader` currently holds.
  static UpdateStatus statusOf(Upgrader upgrader) {
    final latest = Option.fromNullable(upgrader.currentAppStoreVersion)
        .flatMap((v) => AppVersion.create(v).toOption());
    if (upgrader.currentAppStoreVersion == null) {
      return const UpdateStatus.unknown();
    }
    if (!upgrader.isUpdateAvailable()) return const UpdateStatus.upToDate();
    if (upgrader.blocked()) return UpdateStatus.required(latest);
    return latest.match(
      // A newer store version we cannot read (pre-release tag): still newer.
      () => const UpdateStatus.unknown(),
      UpdateStatus.available,
    );
  }
}
