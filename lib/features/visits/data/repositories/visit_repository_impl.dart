import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/visits/data/datasources/visit_local_data_source.dart';
import 'package:wildlog/features/visits/data/models/visit_model.dart';
import 'package:wildlog/features/visits/data/models/visit_store_model.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';
import 'package:wildlog/features/visits/domain/repositories/i_visit_repository.dart';

/// [IVisitRepository] over local storage.
///
/// An invalid stored visit is left out and reported. A write never drops
/// stored visits it cannot read: they are kept as they are on disk.
@LazySingleton(as: IVisitRepository)
final class VisitRepositoryImpl implements IVisitRepository {
  /// Creates the repository.
  new(this._source, this._logger);

  final VisitLocalDataSource _source;
  final AppLogger _logger;

  @override
  Future<Either<VisitFailure, List<Visit>>> getVisits() =>
      _read().map(_visitsOf).run();

  @override
  Future<Either<VisitFailure, List<Visit>>> saveVisit(Visit visit) => _update(
    (visits) =>
        right({...visits, visit.id.value: VisitModel.fromDomain(visit)}),
  );

  @override
  Future<Either<VisitFailure, List<Visit>>> deleteVisit(UniqueId id) => _update(
    (visits) => visits.containsKey(id.value)
        ? right({...visits}..remove(id.value))
        : left(const VisitFailure.notFound()),
  );

  TaskEither<VisitFailure, VisitStoreModel> _read() =>
      TaskEither(_source.getVisits).mapLeft((failure) {
        _logger.error('Failed to read visits: $failure');
        return _failureOf(failure);
      });

  Future<Either<VisitFailure, List<Visit>>> _update(
    Either<VisitFailure, Map<String, VisitModel>> Function(
      Map<String, VisitModel> visits,
    )
    change,
  ) => _read()
      .flatMap(
        (store) =>
            TaskEither.fromEither(change(store.visits))
                .map((visits) => VisitStoreModel(visits: visits)),
      )
      .flatMap(
        (updated) => TaskEither(() async {
          final saved = await _source.saveVisits(updated);
          return saved.mapLeft((failure) {
            _logger.error('Failed to save visits: $failure');
            return _failureOf(failure);
          });
        }).map((_) => _visitsOf(updated)),
      )
      .run();

  List<Visit> _visitsOf(VisitStoreModel store) {
    if (store.invalidCount > 0) {
      _logger.warning(
        'Invalid visits left out',
        fields: {'count': store.invalidCount},
      );
    }
    return store.toDomain();
  }

  static VisitFailure _failureOf(StorageFailure failure) => switch (failure) {
    StorageUnavailable() => const VisitFailure.storage(),
    StorageCorrupted() => const VisitFailure.corruptedData(),
  };
}
