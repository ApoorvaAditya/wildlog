import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/repositories/i_park_repository.dart';

/// Loads every park together with the user's progress.
@injectable
class GetParkOverview implements UseCase<ParkFailure, ParkOverview, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IParkRepository _repository;

  @override
  Future<Either<ParkFailure, ParkOverview>> call(NoParams params) =>
      TaskEither<ParkFailure, ParkOverview>.Do(($) async {
        final catalog = await $(TaskEither(_repository.getCatalog));
        final progress = await $(TaskEither(_repository.getProgress));
        return ParkOverview(catalog: catalog, progress: progress);
      }).run();
}
