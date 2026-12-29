import 'package:app_update/src/update_checker.dart';
import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppUpdatePackageModule`. It needs an app-registered `UpdatePolicy`, so
/// list it in `externalPackageModulesAfter`.
@InjectableInit.microPackage()
void initUpdatePackage() {}

/// Exposes the started checker through its interface.
@module
abstract class UpdateModule {
  /// The same instance as the `UpgraderUpdateChecker`.
  @lazySingleton
  UpdateChecker updateChecker(UpgraderUpdateChecker checker) => checker;
}
