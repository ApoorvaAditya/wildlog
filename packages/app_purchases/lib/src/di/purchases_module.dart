import 'package:app_core/app_core.dart';
import 'package:app_purchases/src/purchases_namespace.dart';
import 'package:app_purchases/src/store_purchase_service.dart';
import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppPurchasesPackageModule`. It needs the app's `KeyValueStorageFactory`
/// and `AppLogger`, plus an app-registered `ProductCatalog` and
/// `PurchaseVerifier`, so list it in `externalPackageModulesAfter`.
@InjectableInit.microPackage()
void initPurchasesPackage() {}

/// Registers the package's own storage (opened before the app starts).
@module
abstract class PurchasesStorageModule {
  /// What the user owns, kept for offline use.
  @preResolve
  @singleton
  @Named(entitlementsStorage)
  Future<KeyValueStorage> openEntitlements(KeyValueStorageFactory factory) =>
      factory.open(PurchasesNamespace.entitlements);
}
