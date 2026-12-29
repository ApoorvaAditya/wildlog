import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:template/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:template/features/settings/data/models/settings_model.dart';
import 'package:template/features/settings/domain/entities/app_settings.dart';
import 'package:template/features/settings/domain/failures/settings_failure.dart';
import 'package:template/features/settings/domain/repositories/i_settings_repository.dart';

/// [ISettingsRepository] backed by a [SettingsLocalDataSource]. The data
/// source never throws; this maps its `StorageFailure`s (and stored data that
/// is not valid settings) to a [SettingsFailure], logging each.
@LazySingleton(as: ISettingsRepository)
final class SettingsRepositoryImpl implements ISettingsRepository {
  /// Creates the repository.
  new(this._localDataSource, this._logger);

  final SettingsLocalDataSource _localDataSource;
  final AppLogger _logger;

  @override
  Future<Either<SettingsFailure, AppSettings>> getSettings() async =>
      (await _localDataSource.getSettings())
          .mapLeft((failure) {
            _logger.error('Failed to read settings: $failure');
            return _failureOf(failure);
          })
          .flatMap(
            (model) => model.match<Either<SettingsFailure, AppSettings>>(
              () => right(AppSettings.defaults),
              (model) => model.toDomain().toEither(() {
                _logger.warning('Stored settings are invalid: $model');
                return const SettingsFailure.corruptedData();
              }),
            ),
          );

  @override
  Future<Either<SettingsFailure, Unit>> saveSettings(
    AppSettings settings,
  ) async =>
      (await _localDataSource.saveSettings(SettingsModel.fromDomain(settings)))
          .mapLeft((failure) {
            _logger.error('Failed to save settings: $failure');
            return _failureOf(failure);
          });

  static SettingsFailure _failureOf(StorageFailure failure) =>
      switch (failure) {
        StorageUnavailable() => const SettingsFailure.storage(),
        StorageCorrupted() => const SettingsFailure.corruptedData(),
      };
}
