import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

/// Contract for every application use case.
///
/// A use case never throws: it returns `Either<F, R>` where `F` is the
/// feature's sealed failure type and `R` the success value. Callers are forced
/// to handle both branches.
abstract interface class UseCase<F, R, P> {
  /// Runs the use case with [params].
  @useResult
  Future<Either<F, R>> call(P params);
}

/// Parameter type for use cases that take no input.
final class NoParams {
  /// Creates the (only) instance of [NoParams].
  const new();
}
