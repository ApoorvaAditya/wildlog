import 'package:app_core/app_core.dart';
import 'package:app_onboarding/src/onboarding_namespace.dart';
import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppOnboardingPackageModule`. It needs the app's `KeyValueStorageFactory`,
/// `AppLogger` and an app-registered `OnboardingFlow`, so list it in
/// `externalPackageModulesAfter`.
@InjectableInit.microPackage()
void initOnboardingPackage() {}

/// Registers the package's own storage (opened before the app starts).
@module
abstract class OnboardingStorageModule {
  /// The onboarding progress store.
  @preResolve
  @singleton
  @Named(onboardingStorage)
  Future<KeyValueStorage> openProgress(KeyValueStorageFactory factory) =>
      factory.open(OnboardingNamespace.progress);
}
