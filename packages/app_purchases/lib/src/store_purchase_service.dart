import 'dart:async';
import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_purchases/src/entitlements.dart';
import 'package:app_purchases/src/product_types.dart';
import 'package:app_purchases/src/purchase_service.dart';
import 'package:app_purchases/src/purchase_types.dart';
import 'package:fpdart/fpdart.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

/// DI name of the entitlements store.
const String entitlementsStorage = 'purchases_entitlements';

/// [PurchaseService] over `in_app_purchase` (App Store and Google Play).
///
/// - **Nothing is granted without verification.** A purchased or restored
///   item is turned into a [PurchaseProof] and handed to the
///   [PurchaseVerifier]; only a confirmed purchase becomes an entitlement.
/// - The purchase is finished with the store (`completePurchase`) after a
///   decision. If the verifier is *unreachable* the purchase is left
///   unfinished, so the store delivers it again on the next launch instead
///   of the user paying for nothing; if it says the proof is *invalid* the
///   purchase is finished without granting anything.
/// - Entitlements are saved, so the app works offline; a subscription stops
///   counting as owned once its verified expiry has passed.
///
/// Typestate: obtained only through [start], so saved entitlements are loaded
/// and the purchase stream is already being listened to (a purchase that was
/// interrupted when the app closed is processed at startup).
@Singleton(as: PurchaseService)
final class StorePurchaseService implements PurchaseService {
  new _(
    this._store,
    this._catalog,
    this._verifier,
    this._storage,
    this._logger,
    this._entitlements,
  );

  /// Loads saved entitlements and starts listening to the store.
  @factoryMethod
  @preResolve
  static Future<StorePurchaseService> start(
    ProductCatalog catalog,
    PurchaseVerifier verifier,
    @Named(entitlementsStorage) KeyValueStorage storage,
    AppLogger logger,
  ) => startWith(InAppPurchase.instance, catalog, verifier, storage, logger);

  /// [start] with an explicit store (tests).
  @visibleForTesting
  static Future<StorePurchaseService> startWith(
    InAppPurchase store,
    ProductCatalog catalog,
    PurchaseVerifier verifier,
    KeyValueStorage storage,
    AppLogger logger,
  ) async {
    final read = await storage.read(_key);
    if (read.isLeft()) logger.error('Could not read the saved purchases');
    final owned = read
        .getOrElse((_) => const None())
        .match(() => Entitlements.none, _decode);
    final service = StorePurchaseService._(
      store,
      catalog,
      verifier,
      storage,
      logger,
      owned,
    );
    service._subscription = store.purchaseStream.listen(
      (purchases) => unawaited(service._handle(purchases)),
      onError: (Object error, StackTrace stackTrace) => logger.error(
        'Purchase stream error',
        error: error,
        stackTrace: stackTrace,
      ),
    );
    return service;
  }

  static const String _key = 'entitlements';

  final InAppPurchase _store;
  final ProductCatalog _catalog;
  final PurchaseVerifier _verifier;
  final KeyValueStorage _storage;
  final AppLogger _logger;
  final StreamController<Entitlements> _changes =
      StreamController<Entitlements>.broadcast();
  final StreamController<PurchaseEvent> _events =
      StreamController<PurchaseEvent>.broadcast();
  late final StreamSubscription<List<PurchaseDetails>> _subscription;
  final Map<ProductId, ProductDetails> _loaded = {};

  Entitlements _entitlements;

  @override
  Entitlements get entitlements => _entitlements;

  @override
  Stream<Entitlements> get entitlementChanges => _changes.stream;

  @override
  Stream<PurchaseEvent> get events => _events.stream;

  static Entitlements _decode(String raw) =>
      decodeJsonObject(raw).match(() => Entitlements.none, (json) {
        final purchases = <VerifiedPurchase>[];
        for (final entry in json.entries) {
          final id = ProductId.create(entry.key).toOption();
          final value = entry.value;
          if (value is! Map<String, dynamic>) continue;
          final expiry = _expiryOf(value['expiresAt']);
          if (id is Some<ProductId> && expiry is Some<Option<DateTime>>) {
            purchases.add(
              VerifiedPurchase(product: id.value, expiresAt: expiry.value),
            );
          }
        }
        return Entitlements.fromVerified(purchases);
      });

  /// `Some(None)` for "never expires", `Some(Some(date))` for a readable
  /// date, `None` for anything else (the entry is skipped).
  static Option<Option<DateTime>> _expiryOf(Object? raw) => switch (raw) {
    null => const Some(None()),
    final String text => Option.fromNullable(
      DateTime.tryParse(text),
    ).map(Some.new),
    _ => const None(),
  };

  String _encode(Entitlements owned) => jsonEncode({
    for (final p in owned.verifiedPurchases)
      p.product.value: {
        'expiresAt': p.expiresAt.map((d) => d.toIso8601String()).toNullable(),
      },
  });

  @override
  Future<Either<PurchaseFailure, List<StoreProduct>>> loadProducts() async {
    try {
      if (!await _store.isAvailable()) {
        return left(const PurchaseFailure.storeUnavailable());
      }
      final response = await _store.queryProductDetails({
        for (final p in _catalog.products.items) p.id.value,
      });
      if (response.error != null) return left(const PurchaseFailure.failed());
      final products = <StoreProduct>[];
      for (final details in response.productDetails) {
        final product = ProductId.create(details.id)
            .toOption()
            .flatMap(_catalog.find)
            .toNullable();
        if (product == null) continue;
        _loaded[product.id] = details;
        products.add(
          StoreProduct(
            product: product,
            title: details.title,
            description: details.description,
            price: details.price,
          ),
        );
      }
      return right(products);
    } on Object catch (error, stackTrace) {
      _logger.error(
        'Could not load products',
        error: error,
        stackTrace: stackTrace,
      );
      return left(const PurchaseFailure.storeUnavailable());
    }
  }

  @override
  Future<Either<PurchaseFailure, Unit>> buy(StoreProduct product) async {
    final details = _loaded[product.product.id];
    if (details == null) return left(const PurchaseFailure.productNotFound());
    try {
      final param = PurchaseParam(productDetails: details);
      final started = switch (product.product.kind) {
        ProductKind.consumable => await _store.buyConsumable(
          purchaseParam: param,
          autoConsume: false,
        ),
        ProductKind.nonConsumable || ProductKind.subscription =>
          await _store.buyNonConsumable(purchaseParam: param),
      };
      return started
          ? right(unit)
          : left(const PurchaseFailure.storeUnavailable());
    } on Object catch (error, stackTrace) {
      _logger.error(
        'Could not start the purchase',
        error: error,
        stackTrace: stackTrace,
      );
      return left(const PurchaseFailure.failed());
    }
  }

  @override
  Future<Either<PurchaseFailure, Unit>> restore() async {
    try {
      await _store.restorePurchases();
      return right(unit);
    } on Object catch (error, stackTrace) {
      _logger.error(
        'Could not restore purchases',
        error: error,
        stackTrace: stackTrace,
      );
      return left(const PurchaseFailure.storeUnavailable());
    }
  }

  Future<void> _handle(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      try {
        await _handleOne(purchase);
      } on Object catch (error, stackTrace) {
        _logger.error(
          'Could not process a purchase',
          error: error,
          stackTrace: stackTrace,
        );
        _events.add(const PurchaseEvent.failed(PurchaseFailure.failed()));
      }
    }
  }

  Future<void> _handleOne(PurchaseDetails purchase) async {
    final id = ProductId.create(purchase.productID).toOption();
    switch (purchase.status) {
      case PurchaseStatus.pending:
        id.match(() {}, (p) => _events.add(PurchaseEvent.pending(p)));
      case PurchaseStatus.canceled:
        id.match(() {}, (p) => _events.add(PurchaseEvent.cancelled(p)));
        await _finish(purchase);
      case PurchaseStatus.error:
        _events.add(const PurchaseEvent.failed(PurchaseFailure.failed()));
        await _finish(purchase);
      case PurchaseStatus.purchased || PurchaseStatus.restored:
        await _verifyAndGrant(purchase, id);
    }
  }

  Future<void> _verifyAndGrant(
    PurchaseDetails purchase,
    Option<ProductId> id,
  ) async {
    final catalogProduct = switch (id.flatMap(_catalog.find)) {
      Some(:final value) => value,
      None() => null,
    };
    if (catalogProduct == null) {
      // Not something this app sells: never grant, but do not loop on it.
      _events.add(
        const PurchaseEvent.failed(PurchaseFailure.productNotFound()),
      );
      await _finish(purchase);
      return;
    }
    final proof = PurchaseProof.fromStore(
      product: catalogProduct.id,
      serverData: purchase.verificationData.serverVerificationData,
      store: purchase.verificationData.source,
      transactionId: Option.fromNullable(purchase.purchaseID),
    );
    final verdict = await _verifier.verify(proof);
    switch (verdict) {
      case Left(value: VerificationUnavailable()):
        // Leave it unfinished: the store delivers it again next launch.
        _events.add(
          const PurchaseEvent.failed(PurchaseFailure.verificationFailed()),
        );
      case Left(value: VerificationInvalid()):
        _events.add(
          const PurchaseEvent.failed(PurchaseFailure.verificationFailed()),
        );
        await _finish(purchase);
      case Right(:final value):
        if (catalogProduct.kind != ProductKind.consumable) {
          await _grant(value);
        }
        _events.add(
          purchase.status == PurchaseStatus.restored
              ? PurchaseEvent.restored(catalogProduct.id)
              : PurchaseEvent.purchased(catalogProduct.id),
        );
        await _finish(purchase);
    }
  }

  Future<void> _grant(VerifiedPurchase verified) async {
    _entitlements = _entitlements.grant(verified);
    if ((await _storage.write(_key, _encode(_entitlements))).isLeft()) {
      // Owned for this session; the store restores it next time.
      _logger.error('Could not save the purchase');
    }
    _changes.add(_entitlements);
  }

  Future<void> _finish(PurchaseDetails purchase) async {
    if (purchase.pendingCompletePurchase) {
      await _store.completePurchase(purchase);
    }
  }

  /// Stops listening to the store.
  Future<void> dispose() async {
    await _subscription.cancel();
    await _changes.close();
    await _events.close();
  }
}
