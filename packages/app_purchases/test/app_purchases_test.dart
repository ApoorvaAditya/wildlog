import 'dart:async';
import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:app_purchases/app_purchases.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_platform_interface/in_app_purchase_platform_interface.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:mocktail/mocktail.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _MockLogger extends Mock implements AppLogger;

class _FakeStore extends InAppPurchasePlatform with MockPlatformInterfaceMixin {
  final controller = StreamController<List<PurchaseDetails>>.broadcast();
  bool available = true;
  Exception? error;
  ProductDetailsResponse? response;
  bool startsPurchase = true;
  final bought = <String>[];
  final consumables = <String>[];
  final completed = <String>[];
  int restores = 0;

  @override
  Stream<List<PurchaseDetails>> get purchaseStream => controller.stream;

  @override
  Future<bool> isAvailable() async {
    if (error != null) throw error!;
    return available;
  }

  @override
  Future<ProductDetailsResponse> queryProductDetails(
    Set<String> identifiers,
  ) async {
    if (error != null) throw error!;
    return response ??
        ProductDetailsResponse(
          productDetails: [for (final id in identifiers) details(id)],
          notFoundIDs: const [],
        );
  }

  @override
  Future<bool> buyNonConsumable({required PurchaseParam purchaseParam}) async {
    if (error != null) throw error!;
    bought.add(purchaseParam.productDetails.id);
    return startsPurchase;
  }

  @override
  Future<bool> buyConsumable({
    required PurchaseParam purchaseParam,
    bool autoConsume = true,
  }) async {
    consumables.add('${purchaseParam.productDetails.id}:$autoConsume');
    return startsPurchase;
  }

  @override
  Future<void> completePurchase(PurchaseDetails purchase) async =>
      completed.add(purchase.productID);

  @override
  Future<void> restorePurchases({String? applicationUserName}) async {
    if (error != null) throw error!;
    restores++;
  }
}

class _Verifier implements PurchaseVerifier {
  Either<VerificationFailure, VerifiedPurchase>? result;
  final proofs = <PurchaseProof>[];

  @override
  Future<Either<VerificationFailure, VerifiedPurchase>> verify(
    PurchaseProof proof,
  ) async {
    proofs.add(proof);
    return result ??
        right(
          VerifiedPurchase(product: proof.product, expiresAt: const None()),
        );
  }
}

ProductDetails details(String id) => ProductDetails(
  id: id,
  title: 'Title $id',
  description: 'About $id',
  price: r'$1.99',
  rawPrice: 1.99,
  currencyCode: 'USD',
);

PurchaseDetails purchase(
  String id,
  PurchaseStatus status, {
  bool pendingComplete = true,
}) => PurchaseDetails(
  purchaseID: 'tx-$id',
  productID: id,
  verificationData: PurchaseVerificationData(
    localVerificationData: 'local',
    serverVerificationData: 'secret-server-data',
    source: 'app_store',
  ),
  transactionDate: '1',
  status: status,
)..pendingCompletePurchase = pendingComplete;

ProductId pid(String id) => ProductId.create(id).getOrElse((f) => fail('$f'));

ProductCatalog catalog() => ProductCatalog.create([
  CatalogProduct(id: pid('pro'), kind: ProductKind.nonConsumable),
  CatalogProduct(id: pid('monthly'), kind: ProductKind.subscription),
  CatalogProduct(id: pid('coins'), kind: ProductKind.consumable),
]).getOrElse((f) => fail('$f'));

Future<void> settle() async {
  for (var i = 0; i < 5; i++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  // The store plugins register platform channels when first touched.
  TestWidgetsFlutterBinding.ensureInitialized();
  // On Android or iOS the first `InAppPurchase.instance` registers the real
  // store; on another platform it leaves the fake in place.
  debugDefaultTargetPlatformOverride = TargetPlatform.linux;
  tearDownAll(() => debugDefaultTargetPlatformOverride = null);
  final now = DateTime.utc(2025, 6);

  group('ProductId and ProductCatalog', () {
    test('ids are 1 to 100 of letters, digits, _ . -', () {
      for (final good in ['pro', 'com.example.pro_1', 'A-b', 'a' * 100]) {
        expect(ProductId.create(good).isRight(), isTrue, reason: good);
      }
      for (final bad in ['', 'a b', 'a/b', 'a' * 101]) {
        expect(ProductId.create(bad).isLeft(), isTrue, reason: bad);
      }
    });

    test('a catalog needs a product, each id once', () {
      expect(ProductCatalog.create([]).isLeft(), isTrue);
      expect(
        ProductCatalog.create([
          CatalogProduct(id: pid('a'), kind: ProductKind.consumable),
          CatalogProduct(id: pid('a'), kind: ProductKind.subscription),
        ]).isLeft(),
        isTrue,
      );
      expect(catalog().products.length, 3);
    });

    test('finds a product by id', () {
      expect(
        catalog().find(pid('pro')).map((p) => p.kind),
        const Some(ProductKind.nonConsumable),
      );
      expect(catalog().find(pid('nope')), const None());
    });
  });

  group('Entitlements', () {
    test('nothing is owned at first', () {
      expect(Entitlements.none.owns(pid('pro'), now: now), isFalse);
    });

    test('a verified purchase is owned, until it expires', () {
      final owned = Entitlements.none
          .grant(VerifiedPurchase(product: pid('pro'), expiresAt: const None()))
          .grant(
            VerifiedPurchase(
              product: pid('monthly'),
              expiresAt: Some(now.add(const Duration(days: 30))),
            ),
          );
      expect(owned.owns(pid('pro'), now: now), isTrue);
      expect(owned.owns(pid('monthly'), now: now), isTrue);
      expect(
        owned.owns(pid('monthly'), now: now.add(const Duration(days: 31))),
        isFalse,
      );
      expect(owned.owns(pid('coins'), now: now), isFalse);
    });

    test('rebuilds from verified purchases and lists them back', () {
      final purchases = [
        VerifiedPurchase(product: pid('pro'), expiresAt: const None()),
        VerifiedPurchase(product: pid('monthly'), expiresAt: Some(now)),
      ];
      final owned = Entitlements.fromVerified(purchases);
      expect(owned.verifiedPurchases, purchases);
      expect(owned, Entitlements.fromVerified(purchases));
    });
  });

  group('PurchaseProof', () {
    test('never shows the server data', () {
      final proof = PurchaseProof.fromStore(
        product: pid('pro'),
        serverData: 'secret-server-data',
        store: 'app_store',
        transactionId: const None(),
      );
      expect(proof.toString(), isNot(contains('secret')));
      expect(proof.toString(), contains('pro'));
    });
  });

  group('StorePurchaseService', () {
    late _FakeStore platform;
    late FakeStorage storage;
    late _Verifier verifier;
    late _MockLogger logger;

    setUp(() {
      platform = _FakeStore();
      InAppPurchasePlatform.instance = platform;
      storage = FakeStorage();
      verifier = _Verifier();
      logger = _MockLogger();
    });

    Future<StorePurchaseService> start() => StorePurchaseService.startWith(
      InAppPurchase.instance,
      catalog(),
      verifier,
      storage,
      logger,
    );

    void expectLogged([int times = 1]) => verify(
      () => logger.error(
        any(),
        error: any(named: 'error'),
        stackTrace: any(named: 'stackTrace'),
      ),
    ).called(times);

    test('starts owning nothing', () async {
      final service = await start();
      expect(service.entitlements, Entitlements.none);
      await service.dispose();
    });

    group('loading products', () {
      test('returns the catalog products with localised prices', () async {
        final service = await start();
        final result = (await service.loadProducts()).toNullable()!;
        expect(
          result.map((p) => p.product.id.value),
          unorderedEquals(['pro', 'monthly', 'coins']),
        );
        expect(result.first.price, r'$1.99');
        await service.dispose();
      });

      test(
        'products the store returns that are not sold are left out',
        () async {
          platform.response = ProductDetailsResponse(
            productDetails: [
              details('pro'),
              details('mystery'),
              details('bad id'),
            ],
            notFoundIDs: const [],
          );
          final service = await start();
          final result = (await service.loadProducts()).toNullable()!;
          expect(result.map((p) => p.product.id.value), ['pro']);
          await service.dispose();
        },
      );

      test(
        'an unavailable store, an error response or a throw are failures',
        () async {
          final service = await start();
          platform.available = false;
          expect(
            await service.loadProducts(),
            left<PurchaseFailure, List<StoreProduct>>(
              const PurchaseFailure.storeUnavailable(),
            ),
          );
          platform
            ..available = true
            ..response = ProductDetailsResponse(
              productDetails: const [],
              notFoundIDs: const [],
              error: IAPError(source: 'x', code: 'c', message: 'm'),
            );
          expect(
            await service.loadProducts(),
            left<PurchaseFailure, List<StoreProduct>>(
              const PurchaseFailure.failed(),
            ),
          );
          platform
            ..response = null
            ..error = Exception('native');
          expect(
            await service.loadProducts(),
            left<PurchaseFailure, List<StoreProduct>>(
              const PurchaseFailure.storeUnavailable(),
            ),
          );
          expectLogged();
          await service.dispose();
        },
      );
    });

    group('buying', () {
      Future<(StorePurchaseService, List<StoreProduct>)> loaded() async {
        final service = await start();
        return (service, (await service.loadProducts()).toNullable()!);
      }

      StoreProduct byId(List<StoreProduct> products, String id) =>
          products.firstWhere((p) => p.product.id.value == id);

      test('starts the right kind of purchase', () async {
        final (service, products) = await loaded();
        expect(
          await service.buy(byId(products, 'pro')),
          right<PurchaseFailure, Unit>(unit),
        );
        await service.buy(byId(products, 'monthly'));
        await service.buy(byId(products, 'coins'));
        expect(platform.bought, ['pro', 'monthly']);
        // The app consumes them after verification, not the store.
        expect(platform.consumables, ['coins:false']);
        await service.dispose();
      });

      test('a product that was never loaded cannot be bought', () async {
        final service = await start();
        final product = StoreProduct(
          product: CatalogProduct(
            id: pid('pro'),
            kind: ProductKind.nonConsumable,
          ),
          title: 't',
          description: 'd',
          price: 'p',
        );
        expect(
          await service.buy(product),
          left<PurchaseFailure, Unit>(const PurchaseFailure.productNotFound()),
        );
        await service.dispose();
      });

      test(
        'a store that does not start the purchase, or throws, is a failure',
        () async {
          final (service, products) = await loaded();
          platform.startsPurchase = false;
          expect(
            await service.buy(byId(products, 'pro')),
            left<PurchaseFailure, Unit>(
              const PurchaseFailure.storeUnavailable(),
            ),
          );
          platform
            ..startsPurchase = true
            ..error = Exception('native');
          expect(
            await service.buy(byId(products, 'pro')),
            left<PurchaseFailure, Unit>(const PurchaseFailure.failed()),
          );
          expectLogged();
          await service.dispose();
        },
      );
    });

    group('restoring', () {
      test('asks the store, and failures are typed', () async {
        final service = await start();
        expect(await service.restore(), right<PurchaseFailure, Unit>(unit));
        expect(platform.restores, 1);
        platform.error = Exception('native');
        expect(
          await service.restore(),
          left<PurchaseFailure, Unit>(const PurchaseFailure.storeUnavailable()),
        );
        expectLogged();
        await service.dispose();
      });
    });

    group('purchases arriving from the store', () {
      Future<(StorePurchaseService, List<PurchaseEvent>)> listening() async {
        final service = await start();
        final events = <PurchaseEvent>[];
        service.events.listen(events.add);
        return (service, events);
      }

      test(
        'a verified non-consumable is granted, saved and finished',
        () async {
          final (service, events) = await listening();
          final changes = <Entitlements>[];
          service.entitlementChanges.listen(changes.add);

          platform.controller.add([purchase('pro', PurchaseStatus.purchased)]);
          await settle();

          expect(service.entitlements.owns(pid('pro'), now: now), isTrue);
          expect(events, [PurchaseEvent.purchased(pid('pro'))]);
          expect(platform.completed, ['pro']);
          expect(changes, hasLength(1));
          expect(verifier.proofs.single.serverData, 'secret-server-data');
          expect(verifier.proofs.single.store, 'app_store');
          expect(verifier.proofs.single.transactionId, const Some('tx-pro'));
          final saved =
              jsonDecode(storage.data['entitlements']!) as Map<String, dynamic>;
          expect(saved['pro'], {'expiresAt': null});
          await service.dispose();
        },
      );

      test('a subscription is owned until its verified expiry', () async {
        final expires = DateTime.utc(2099);
        verifier.result = right(
          VerifiedPurchase(product: pid('monthly'), expiresAt: Some(expires)),
        );
        final (service, _) = await listening();
        platform.controller.add([
          purchase('monthly', PurchaseStatus.purchased),
        ]);
        await settle();
        expect(service.entitlements.owns(pid('monthly'), now: now), isTrue);
        expect(
          service.entitlements.owns(pid('monthly'), now: DateTime.utc(2100)),
          isFalse,
        );
        await service.dispose();
      });

      test(
        'a consumable is verified and finished but never an entitlement',
        () async {
          final (service, events) = await listening();
          platform.controller.add([
            purchase('coins', PurchaseStatus.purchased),
          ]);
          await settle();
          expect(events, [PurchaseEvent.purchased(pid('coins'))]);
          expect(service.entitlements, Entitlements.none);
          expect(platform.completed, ['coins']);
          expect(storage.data, isEmpty);
          await service.dispose();
        },
      );

      test('a restored purchase is announced as restored', () async {
        final (service, events) = await listening();
        platform.controller.add([purchase('pro', PurchaseStatus.restored)]);
        await settle();
        expect(events, [PurchaseEvent.restored(pid('pro'))]);
        expect(service.entitlements.owns(pid('pro'), now: now), isTrue);
        await service.dispose();
      });

      test('an invalid proof grants nothing, and is finished', () async {
        verifier.result = left(const VerificationFailure.invalid());
        final (service, events) = await listening();
        platform.controller.add([purchase('pro', PurchaseStatus.purchased)]);
        await settle();
        expect(service.entitlements.owns(pid('pro'), now: now), isFalse);
        expect(events, [
          const PurchaseEvent.failed(PurchaseFailure.verificationFailed()),
        ]);
        expect(platform.completed, ['pro']);
        await service.dispose();
      });

      test(
        'an unreachable verifier grants nothing and leaves it unfinished',
        () async {
          verifier.result = left(const VerificationFailure.unavailable());
          final (service, events) = await listening();
          platform.controller.add([purchase('pro', PurchaseStatus.purchased)]);
          await settle();
          expect(service.entitlements.owns(pid('pro'), now: now), isFalse);
          expect(events, [
            const PurchaseEvent.failed(PurchaseFailure.verificationFailed()),
          ]);
          expect(platform.completed, isEmpty);
          await service.dispose();
        },
      );

      test('a product the app does not sell is never granted', () async {
        final (service, events) = await listening();
        platform.controller.add([
          purchase('mystery', PurchaseStatus.purchased),
          purchase('bad id', PurchaseStatus.purchased),
        ]);
        await settle();
        expect(service.entitlements, Entitlements.none);
        expect(verifier.proofs, isEmpty);
        expect(events, hasLength(2));
        expect(
          events.first,
          const PurchaseEvent.failed(PurchaseFailure.productNotFound()),
        );
        await service.dispose();
      });

      test('pending, cancelled and failed purchases are reported', () async {
        final (service, events) = await listening();
        platform.controller.add([
          purchase('pro', PurchaseStatus.pending, pendingComplete: false),
          purchase('pro', PurchaseStatus.canceled),
          purchase('pro', PurchaseStatus.error),
        ]);
        await settle();
        expect(events, [
          PurchaseEvent.pending(pid('pro')),
          PurchaseEvent.cancelled(pid('pro')),
          const PurchaseEvent.failed(PurchaseFailure.failed()),
        ]);
        expect(service.entitlements, Entitlements.none);
        expect(platform.completed, ['pro', 'pro']);
        await service.dispose();
      });

      test('events for an unknown id are skipped quietly', () async {
        final (service, events) = await listening();
        platform.controller.add([
          purchase('bad id', PurchaseStatus.pending),
          purchase('bad id', PurchaseStatus.canceled),
        ]);
        await settle();
        expect(events, isEmpty);
        await service.dispose();
      });

      test('a purchase needing no finishing is not finished', () async {
        final (service, _) = await listening();
        platform.controller.add([
          purchase('pro', PurchaseStatus.purchased, pendingComplete: false),
        ]);
        await settle();
        expect(service.entitlements.owns(pid('pro'), now: now), isTrue);
        expect(platform.completed, isEmpty);
        await service.dispose();
      });

      test('a failing save keeps the purchase for this session', () async {
        storage.writeFailure = const Some(StorageFailure.unavailable());
        final (service, _) = await listening();
        platform.controller.add([purchase('pro', PurchaseStatus.purchased)]);
        await settle();
        expect(service.entitlements.owns(pid('pro'), now: now), isTrue);
        expectLogged();
        await service.dispose();
      });

      test('a verifier that throws is reported, not escaped', () async {
        final broken = _ThrowingVerifier();
        final service = await StorePurchaseService.startWith(
          InAppPurchase.instance,
          catalog(),
          broken,
          storage,
          logger,
        );
        final events = <PurchaseEvent>[];
        service.events.listen(events.add);
        platform.controller.add([purchase('pro', PurchaseStatus.purchased)]);
        await settle();
        expect(events, [const PurchaseEvent.failed(PurchaseFailure.failed())]);
        expect(service.entitlements, Entitlements.none);
        expectLogged();
        await service.dispose();
      });

      test('a stream error is logged and the stream keeps working', () async {
        final (service, events) = await listening();
        platform.controller.addError(Exception('native'));
        platform.controller.add([purchase('pro', PurchaseStatus.purchased)]);
        await settle();
        expectLogged();
        expect(events, [PurchaseEvent.purchased(pid('pro'))]);
        await service.dispose();
      });
    });

    group('saved entitlements', () {
      test('survive a restart', () async {
        final first = await start();
        platform.controller.add([purchase('pro', PurchaseStatus.purchased)]);
        await settle();
        await first.dispose();

        final second = await start();
        expect(second.entitlements.owns(pid('pro'), now: now), isTrue);
        await second.dispose();
      });

      test('an unreadable store starts with nothing, and is logged', () async {
        storage.readFailure = const Some(StorageFailure.unavailable());
        final service = await start();
        expect(service.entitlements, Entitlements.none);
        expectLogged();
        await service.dispose();
      });

      test('corrupt saved data never grants anything', () async {
        for (final raw in [
          'not json',
          '[]',
          '{"pro": 5}',
          '{"bad id": {"expiresAt": null}}',
          '{"pro": {"expiresAt": "garbage"}}',
          '{"pro": {"expiresAt": 5}}',
        ]) {
          storage.data['entitlements'] = raw;
          final service = await start();
          expect(
            service.entitlements.owns(pid('pro'), now: now),
            isFalse,
            reason: raw,
          );
          await service.dispose();
        }
      });

      test('good entries survive next to bad ones', () async {
        storage.data['entitlements'] = jsonEncode({
          'pro': {'expiresAt': null},
          'monthly': 'oops',
        });
        final service = await start();
        expect(service.entitlements.owns(pid('pro'), now: now), isTrue);
        expect(service.entitlements.owns(pid('monthly'), now: now), isFalse);
        await service.dispose();
      });
    });
  });

  test('the package namespace is pinned, at version 1 and per device', () {
    expect(
      PurchasesNamespace.entitlements.storageName,
      'purchases_entitlements',
    );
    expect(PurchasesNamespace.entitlements.schemaVersion, 1);
    // Kept when the user signs out.
    expect(PurchasesNamespace.entitlements.scope, StorageScope.device);
  });

  test('opt-in registers the service and its own storage', () async {
    initPurchasesPackage();
    InAppPurchasePlatform.instance = _FakeStore();
    final getIt = GetIt.asNewInstance()
      ..registerSingleton<KeyValueStorageFactory>(_Factory())
      ..registerSingleton<AppLogger>(_MockLogger())
      ..registerSingleton<ProductCatalog>(catalog())
      ..registerSingleton<PurchaseVerifier>(_Verifier());
    await AppPurchasesPackageModule().init(GetItHelper(getIt));
    expect(getIt<PurchaseService>(), isA<StorePurchaseService>());
    await getIt.reset();
  });
}

class _ThrowingVerifier implements PurchaseVerifier {
  @override
  Future<Either<VerificationFailure, VerifiedPurchase>> verify(
    PurchaseProof proof,
  ) async => throw Exception('network');
}

class _Factory implements KeyValueStorageFactory {
  @override
  Future<KeyValueStorage> open(StorageNamespace namespace) async =>
      FakeStorage();
}
