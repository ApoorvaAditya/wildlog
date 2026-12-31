import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/entities/park_progress.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';

/// Parks and the user's progress on them. Never throws: every error is a
/// [ParkFailure].
abstract interface class IParkRepository {
  /// The countries there are parks for, in the order of the index file.
  @useResult
  Future<Either<ParkFailure, NonEmptyList<Country>>> getCountries();

  /// Every park of [country].
  @useResult
  Future<Either<ParkFailure, ParkCatalog>> getCatalog(Country country);

  /// The statuses the user has set, or [ParkProgress.empty].
  @useResult
  Future<Either<ParkFailure, ParkProgress>> getProgress();

  /// Sets the park with [id] to [status] and returns the saved progress.
  @useResult
  Future<Either<ParkFailure, ParkProgress>> setStatus(
    ParkId id,
    ParkStatus status,
  );
}
