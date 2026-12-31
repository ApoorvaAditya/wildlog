import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/repositories/i_park_repository.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';

/// Loads every park of a country together with the user's progress.
@injectable
class GetParkOverview implements UseCase<ParkFailure, ParkOverview, Country> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IParkRepository _repository;

  @override
  Future<Either<ParkFailure, ParkOverview>> call(Country country) =>
      TaskEither<ParkFailure, ParkOverview>.Do(($) async {
        final catalog = await $(
          TaskEither(() => _repository.getCatalog(country)),
        );
        final progress = await $(TaskEither(_repository.getProgress));
        return ParkOverview(catalog: catalog, progress: progress);
      }).run();
}

/// Loads the countries there are parks for.
@injectable
class GetCountries
    implements UseCase<ParkFailure, NonEmptyList<Country>, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IParkRepository _repository;

  @override
  Future<Either<ParkFailure, NonEmptyList<Country>>> call(NoParams params) =>
      _repository.getCountries();
}
