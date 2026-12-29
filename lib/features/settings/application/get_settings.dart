import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:template/features/settings/domain/entities/app_settings.dart';
import 'package:template/features/settings/domain/failures/settings_failure.dart';
import 'package:template/features/settings/domain/repositories/i_settings_repository.dart';

/// Loads the saved settings.
@injectable
class GetSettings implements UseCase<SettingsFailure, AppSettings, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final ISettingsRepository _repository;

  @override
  Future<Either<SettingsFailure, AppSettings>> call(NoParams params) =>
      _repository.getSettings();
}
