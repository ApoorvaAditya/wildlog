import 'package:app_biometrics/src/app_lock.dart';
import 'package:app_biometrics/src/biometrics_namespace.dart';
import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppBiometricsPackageModule`. It needs the app's `KeyValueStorageFactory`,
/// `AppLifecycle`, `AppLogger` and an app-registered `LockPolicy`, so list it
/// in `externalPackageModulesAfter`.
@InjectableInit.microPackage()
void initBiometricsPackage() {}

/// Registers the package's own storage (opened before the app starts).
@module
abstract class BiometricsStorageModule {
  /// The app lock store.
  @preResolve
  @singleton
  @Named(appLockStorage)
  Future<KeyValueStorage> openAppLock(KeyValueStorageFactory factory) =>
      factory.open(BiometricsNamespace.appLock);
}
