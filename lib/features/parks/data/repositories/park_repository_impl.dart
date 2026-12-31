import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/parks/data/datasources/park_catalog_data_source.dart';
import 'package:wildlog/features/parks/data/datasources/park_progress_local_data_source.dart';
import 'package:wildlog/features/parks/data/models/park_progress_model.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/entities/park_progress.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/repositories/i_park_repository.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';

/// [IParkRepository] over the bundled park data file and local storage.
///
/// Bad data is recovered where it can be: an invalid park or status entry is
/// left out and reported, and unreadable stored progress is reported as
/// [ParkFailure.corruptedProgress] so the next save overwrites it.
@LazySingleton(as: IParkRepository)
final class ParkRepositoryImpl implements IParkRepository {
  /// Creates the repository.
  new(this._catalogSource, this._progressSource, this._clock, this._logger);

  final ParkCatalogDataSource _catalogSource;
  final ParkProgressLocalDataSource _progressSource;
  final Clock _clock;
  final AppLogger _logger;

  @override
  Future<Either<ParkFailure, NonEmptyList<Country>>> getCountries() async {
    switch (await _catalogSource.getIndex()) {
      case None():
        _logger.error('Parks index unreadable');
        return left(const ParkFailure.catalogUnavailable());
      case Some(value: final model):
        if (model.invalidCodes case final codes when codes.isNotEmpty) {
          _logger.warning(
            'Invalid countries left out',
            fields: {'codes': codes},
          );
        }
        return model.toDomain().toEither(() {
          _logger.error('Parks index lists no valid country');
          return const ParkFailure.catalogCorrupted();
        });
    }
  }

  @override
  Future<Either<ParkFailure, ParkCatalog>> getCatalog(Country country) async {
    switch (await _catalogSource.getCatalog(country)) {
      case None():
        _logger.error(
          'Park data file unreadable',
          fields: {'country': country.code},
        );
        return left(const ParkFailure.catalogUnavailable());
      case Some(value: final model):
        if (model.invalidParkIds(country) case final ids when ids.isNotEmpty) {
          _logger.warning('Invalid parks left out', fields: {'ids': ids});
        }
        return model.toDomain(country).toEither(() {
          _logger.error(
            'Park data file holds no valid park',
            fields: {'country': country.code},
          );
          return const ParkFailure.catalogCorrupted();
        });
    }
  }

  @override
  Future<Either<ParkFailure, ParkProgress>> getProgress() async =>
      (await _progressSource.getProgress())
          .mapLeft((failure) {
            _logger.error('Failed to read park statuses: $failure');
            return _failureOf(failure);
          })
          .map(
            (stored) => stored.match(() => ParkProgress.empty, (model) {
              if (model.hasInvalidEntries) {
                _logger.warning('Invalid park statuses left out');
              }
              return model.toDomain();
            }),
          );

  @override
  Future<Either<ParkFailure, ParkProgress>> setStatus(
    ParkId id,
    ParkStatus status,
  ) => TaskEither<ParkFailure, ParkProgress>(getProgress)
      // Unreadable progress is replaced rather than blocking every save.
      .orElse<ParkFailure>(
        (failure) => switch (failure) {
          ParkCorruptedProgress() =>
            TaskEither<ParkFailure, ParkProgress>.right(ParkProgress.empty),
          ParkCatalogUnavailable() ||
          ParkCatalogCorrupted() ||
          ParkStorageFailure() => TaskEither<ParkFailure, ParkProgress>.left(
            failure,
          ),
        },
      )
      .map((progress) => progress.withStatus(id, status, _clock.now()))
      .flatMap(
        (updated) => TaskEither<ParkFailure, Unit>(() async {
          final saved = await _progressSource.saveProgress(
            ParkProgressModel.fromDomain(updated),
          );
          return saved.mapLeft((failure) {
            _logger.error('Failed to save park statuses: $failure');
            return _failureOf(failure);
          });
        }).map((_) => updated),
      )
      .run();

  static ParkFailure _failureOf(StorageFailure failure) => switch (failure) {
    StorageUnavailable() => const ParkFailure.storage(),
    StorageCorrupted() => const ParkFailure.corruptedProgress(),
  };
}
