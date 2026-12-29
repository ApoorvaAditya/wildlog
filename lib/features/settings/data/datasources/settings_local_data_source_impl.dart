import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:template/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:template/features/settings/data/models/settings_model.dart';
import 'package:template/features/settings/data/settings_data_module.dart';

/// [SettingsLocalDataSource] storing settings as one JSON document in the
/// settings feature's [KeyValueStorage].
@LazySingleton(as: SettingsLocalDataSource)
final class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  /// Creates the data source on top of the settings feature's [_storage].
  new(@Named(settingsStorage) this._storage);

  /// Key of the settings document.
  static const String key = 'app_settings';

  final KeyValueStorage _storage;

  @override
  Future<Either<StorageFailure, Option<SettingsModel>>> getSettings() async =>
      (await _storage.read(key)).flatMap(
        (stored) => switch (stored) {
          None() => right(const None()),
          Some(value: final raw) =>
            decodeJsonModel(raw, SettingsModel.fromJson).match(
              () => left(const StorageFailure.corrupted()),
              (model) => right(Some(model)),
            ),
        },
      );

  @override
  Future<Either<StorageFailure, Unit>> saveSettings(SettingsModel model) =>
      _storage.write(key, jsonEncode(model.toJson()));
}
