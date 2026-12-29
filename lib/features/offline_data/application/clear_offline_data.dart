import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Forgets every saved copy of fetched data (the "clear offline data"
/// action). The next time the network is unavailable, those screens show an
/// error instead of an old copy.
@injectable
class ClearOfflineData implements UseCase<ErasureFailure, Unit, NoParams> {
  /// Creates the use case on top of [_cache].
  const new(this._cache);

  final OfflineCache _cache;

  @override
  Future<Either<ErasureFailure, Unit>> call(NoParams params) => _cache.clear();
}
