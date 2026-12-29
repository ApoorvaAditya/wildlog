import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:template/features/settings/data/models/settings_model.dart';

/// Local storage contract for settings. Never throws: every problem is a
/// [StorageFailure].
abstract interface class SettingsLocalDataSource {
  /// The stored settings, `None` when nothing is stored, or
  /// `StorageFailure.corrupted` when what is stored cannot be understood.
  @useResult
  Future<Either<StorageFailure, Option<SettingsModel>>> getSettings();

  /// Stores [model], replacing previous settings.
  @useResult
  Future<Either<StorageFailure, Unit>> saveSettings(SettingsModel model);
}
