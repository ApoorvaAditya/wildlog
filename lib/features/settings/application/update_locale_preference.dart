import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:template/features/settings/application/update_settings.dart';
import 'package:template/features/settings/domain/entities/app_settings.dart';
import 'package:template/features/settings/domain/failures/settings_failure.dart';
import 'package:template/features/settings/domain/repositories/i_settings_repository.dart';
import 'package:template/features/settings/domain/value_objects/locale_preference.dart';

/// Saves a new [LocalePreference] and returns the updated settings.
@injectable
class UpdateLocalePreference
    implements UseCase<SettingsFailure, AppSettings, LocalePreference> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final ISettingsRepository _repository;

  @override
  Future<Either<SettingsFailure, AppSettings>> call(LocalePreference params) =>
      updateSettings(_repository, (s) => s.copyWith(locale: params));
}
