// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_core/app_core.dart' as _i130;
import 'package:app_purchases/src/di/purchases_module.dart' as _i772;
import 'package:app_purchases/src/product_types.dart' as _i583;
import 'package:app_purchases/src/purchase_service.dart' as _i34;
import 'package:app_purchases/src/purchase_types.dart' as _i631;
import 'package:app_purchases/src/store_purchase_service.dart' as _i1053;
import 'package:injectable/injectable.dart' as _i526;

class AppPurchasesPackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) async {
    final purchasesStorageModule = _$PurchasesStorageModule();
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => purchasesStorageModule.openEntitlements(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'purchases_entitlements',
      preResolve: true,
    );
    await gh.singletonAsync<_i34.PurchaseService>(
      () => _i1053.StorePurchaseService.start(
        gh<_i583.ProductCatalog>(),
        gh<_i631.PurchaseVerifier>(),
        gh<_i130.KeyValueStorage>(instanceName: 'purchases_entitlements'),
        gh<_i130.AppLogger>(),
      ),
      preResolve: true,
    );
  }
}

class _$PurchasesStorageModule extends _i772.PurchasesStorageModule {}
