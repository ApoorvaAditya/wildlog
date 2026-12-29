import 'package:fpdart/fpdart.dart';
import 'package:template/features/settings/domain/entities/app_settings.dart';
import 'package:template/features/settings/domain/failures/settings_failure.dart';
import 'package:template/features/settings/domain/repositories/i_settings_repository.dart';

/// Loads the settings, applies [change] and saves the result.
///
/// Corrupted stored settings are replaced (starting from
/// [AppSettings.defaults]) rather than blocking every future change; storage
/// failures are returned. Never throws.
Future<Either<SettingsFailure, AppSettings>> updateSettings(
  ISettingsRepository repository,
  AppSettings Function(AppSettings current) change,
) => TaskEither<SettingsFailure, AppSettings>(repository.getSettings)
    .orElse<SettingsFailure>(
      (failure) => switch (failure) {
        SettingsCorruptedDataFailure() =>
          TaskEither<SettingsFailure, AppSettings>.right(AppSettings.defaults),
        SettingsStorageFailure() =>
          TaskEither<SettingsFailure, AppSettings>.left(failure),
      },
    )
    .map(change)
    .flatMap(
      (updated) => TaskEither<SettingsFailure, Unit>(
        () => repository.saveSettings(updated),
      ).map((_) => updated),
    )
    .run();
