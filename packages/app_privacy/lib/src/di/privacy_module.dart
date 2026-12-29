import 'package:app_core/app_core.dart';
import 'package:app_privacy/src/consent_service.dart';
import 'package:app_privacy/src/privacy_namespace.dart';
import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppPrivacyPackageModule`. It needs the app's `KeyValueStorageFactory`,
/// `AppLogger` and `LocalDataEraser`, plus an app-registered `ConsentPolicy`
/// and `RemoteAccountDeleter`, so list it in `externalPackageModulesAfter`.
@InjectableInit.microPackage()
void initPrivacyPackage() {}

/// Registers the package's own storage (opened before the app starts).
@module
abstract class PrivacyStorageModule {
  /// The consent store.
  @preResolve
  @singleton
  @Named(consentStorage)
  Future<KeyValueStorage> openConsent(KeyValueStorageFactory factory) =>
      factory.open(PrivacyNamespace.consent);
}
