/// Coarse network reachability of the device.
enum ConnectivityStatus {
  /// At least one network interface is up.
  online,

  /// No network interface is up.
  offline,
}

/// Reports whether the device has a network connection.
///
/// "Online" means a network interface is up, not that a given server is
/// reachable: always handle `NetworkFailure.noConnection` from requests too.
abstract interface class ConnectivityService {
  /// The current status.
  Future<ConnectivityStatus> current();

  /// Emits whenever the status changes.
  Stream<ConnectivityStatus> get changes;
}
