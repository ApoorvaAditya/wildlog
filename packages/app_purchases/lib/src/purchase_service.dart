import 'package:app_purchases/src/entitlements.dart';
import 'package:app_purchases/src/product_types.dart';
import 'package:app_purchases/src/purchase_types.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

/// Sells products and knows what the user owns. Never throws.
abstract interface class PurchaseService {
  /// What the user owns now. Kept between launches, so it works offline.
  Entitlements get entitlements;

  /// Every change of [entitlements].
  Stream<Entitlements> get entitlementChanges;

  /// What happens to purchases: pending, purchased, restored, cancelled,
  /// failed. Listen to show the user the outcome.
  Stream<PurchaseEvent> get events;

  /// The catalog's products as the store describes them (localised price).
  /// Products the store does not know are left out.
  @useResult
  Future<Either<PurchaseFailure, List<StoreProduct>>> loadProducts();

  /// Starts buying [product]. The outcome arrives on [events].
  @useResult
  Future<Either<PurchaseFailure, Unit>> buy(StoreProduct product);

  /// Asks the store for the user's earlier purchases. Each one is verified
  /// and arrives on [events] as `restored`.
  @useResult
  Future<Either<PurchaseFailure, Unit>> restore();
}
