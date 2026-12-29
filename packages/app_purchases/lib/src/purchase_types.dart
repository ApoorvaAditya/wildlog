import 'package:app_purchases/src/product_types.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'purchase_types.freezed.dart';

/// What the store gave the app as evidence of a purchase. Send it to your
/// server, which asks Apple or Google whether it is genuine; the app cannot
/// tell. Its [serverData] is sensitive, so [toString] hides it.
///
/// `copyWith` is disabled: a proof must stay as the store issued it.
@Freezed(copyWith: false)
abstract class PurchaseProof with _$PurchaseProof {
  const new _();

  /// Built by the package from a store purchase.
  const factory fromStore({
    required ProductId product,
    required String serverData,
    required String store,
    required Option<String> transactionId,
  }) = _PurchaseProof;

  @override
  String toString() => 'PurchaseProof(${product.value}, <redacted>)';
}

/// A purchase the verifier confirmed: the product, and for a subscription
/// when access ends.
@freezed
abstract class VerifiedPurchase with _$VerifiedPurchase {
  /// Confirms [product]; [expiresAt] is `None` for a purchase that never
  /// expires.
  const factory({
    required ProductId product,
    required Option<DateTime> expiresAt,
  }) = _VerifiedPurchase;
}

/// Why a proof was not accepted.
@freezed
sealed class VerificationFailure with _$VerificationFailure {
  /// The server could not be reached. The purchase stays unfinished and the
  /// store delivers it again later, so the user is not charged for nothing.
  const factory unavailable() = VerificationUnavailable;

  /// The proof is not genuine (or not for this app). Nothing is granted.
  const factory invalid() = VerificationInvalid;
}

/// Checks a purchase proof, normally by asking the app's server to verify the
/// receipt or purchase token with Apple or Google. Implemented by the app.
/// Never throws.
abstract interface class PurchaseVerifier {
  /// Confirms or rejects [proof].
  @useResult
  Future<Either<VerificationFailure, VerifiedPurchase>> verify(
    PurchaseProof proof,
  );
}

/// Why a store operation failed.
@freezed
sealed class PurchaseFailure with _$PurchaseFailure {
  /// The store cannot be used (no store on this device, offline, billing
  /// disabled).
  const factory storeUnavailable() = PurchaseStoreUnavailable;

  /// The product was not loaded from the store, or the store does not know it.
  const factory productNotFound() = PurchaseProductNotFound;

  /// The store reported an error.
  const factory failed() = PurchaseFailed;

  /// The purchase went through the store but could not be verified.
  const factory verificationFailed() = PurchaseVerificationFailed;
}

/// What happened to a purchase, as the user would see it.
@freezed
sealed class PurchaseEvent with _$PurchaseEvent {
  /// Waiting for approval (a parent, a slow payment method).
  const factory pending(ProductId product) = PurchasePending;

  /// Paid, verified and, for non-consumables and subscriptions, now owned.
  const factory purchased(ProductId product) = PurchasePurchased;

  /// Owned again after a restore.
  const factory restored(ProductId product) = PurchaseRestored;

  /// The user backed out.
  const factory cancelled(ProductId product) = PurchaseCancelled;

  /// It did not work out.
  const factory failed(PurchaseFailure failure) = PurchaseFailedEvent;
}
