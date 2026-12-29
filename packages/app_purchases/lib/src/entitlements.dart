import 'package:app_purchases/src/product_types.dart';
import 'package:app_purchases/src/purchase_types.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'entitlements.freezed.dart';

/// What the user owns: verified non-consumables and subscriptions, each with
/// when access ends (`None` = never). It can only be built from
/// [VerifiedPurchase]s, which come from the app's [PurchaseVerifier], so
/// ownership is never granted without a verification decision.
///
/// `copyWith` is disabled: it would let callers grant themselves a product.
@Freezed(copyWith: false)
abstract class Entitlements with _$Entitlements {
  const new _();

  const factory _internal(Map<ProductId, Option<DateTime>> granted) =
      _Entitlements;

  /// Nothing owned yet.
  static const Entitlements none = Entitlements._internal({});

  /// Whether [product] is owned at [now]: granted, and not expired.
  bool owns(ProductId product, {required DateTime now}) =>
      granted[product]?.match(() => true, now.isBefore) ?? false;

  /// These entitlements plus the verified [purchase].
  Entitlements grant(VerifiedPurchase purchase) => Entitlements._internal({
    ...granted,
    purchase.product: purchase.expiresAt,
  });

  /// Rebuilds entitlements from earlier verified purchases (what was saved).
  // A static method, not a second factory: freezed would treat a second
  // factory as another union case.
  static Entitlements fromVerified(Iterable<VerifiedPurchase> purchases) =>
      purchases.fold(none, (owned, p) => owned.grant(p));

  /// The verified purchases these entitlements stand for.
  List<VerifiedPurchase> get verifiedPurchases => [
    for (final entry in granted.entries)
      VerifiedPurchase(product: entry.key, expiresAt: entry.value),
  ];
}
