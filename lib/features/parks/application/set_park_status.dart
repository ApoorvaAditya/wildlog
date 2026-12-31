import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/parks/domain/entities/park_progress.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/repositories/i_park_repository.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';

part 'set_park_status.freezed.dart';

/// Which park gets which status.
@freezed
abstract class SetParkStatusParams with _$SetParkStatusParams {
  /// Creates the parameters.
  const factory({required ParkId parkId, required ParkStatus status}) =
      _SetParkStatusParams;
}

/// Sets a park's status and returns the saved progress.
@injectable
class SetParkStatus
    implements UseCase<ParkFailure, ParkProgress, SetParkStatusParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IParkRepository _repository;

  @override
  Future<Either<ParkFailure, ParkProgress>> call(SetParkStatusParams params) =>
      _repository.setStatus(params.parkId, params.status);
}
