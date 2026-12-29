import 'package:app_core/app_core.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:injectable/injectable.dart';

/// [ConnectivityService] backed by `connectivity_plus`.
@LazySingleton(as: ConnectivityService)
final class ConnectivityPlusService implements ConnectivityService {
  /// Wraps [_connectivity] (inject a mock in tests).
  new(this._connectivity);

  /// Production instance used by DI.
  @factoryMethod
  new create() : this(Connectivity());

  final Connectivity _connectivity;

  @override
  Future<ConnectivityStatus> current() async =>
      _toStatus(await _connectivity.checkConnectivity());

  @override
  Stream<ConnectivityStatus> get changes =>
      _connectivity.onConnectivityChanged.map(_toStatus).distinct();

  static ConnectivityStatus _toStatus(List<ConnectivityResult> results) =>
      results.every((r) => r == ConnectivityResult.none)
      ? ConnectivityStatus.offline
      : ConnectivityStatus.online;
}
