import 'package:app_core/app_core.dart';

/// The package's own local stores (names are on-disk file names: they never
/// change; prefixed with the package so they cannot collide with the app's).
enum BiometricsNamespace implements StorageNamespace {
  /// Whether the user turned the app lock on.
  appLock;

  @override
  String get storageName => switch (this) {
    appLock => 'biometrics_app_lock',
  };

  @override
  StorageScope get scope => switch (this) {
    appLock => StorageScope.device,
  };

  @override
  List<StorageMigration> get migrations => switch (this) {
    appLock => const [],
  };
}
