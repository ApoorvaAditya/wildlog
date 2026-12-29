# app_purchases

In-app purchases and subscriptions over
[`in_app_purchase`](https://pub.dev/packages/in_app_purchase) (App Store and
Google Play): a validated catalog, proofs that your server can verify, and
entitlements granted **only after verification**.

Optional: the app does not depend on this package until you opt in. 100% test
coverage is enforced by `tool/check_packages.dart`.

## Opt in

1. Add `app_purchases: {path: packages/app_purchases}` to the app's
   `pubspec.yaml`.
2. Register what only the app knows:
   ```dart
   @module
   abstract class PurchaseSettingsModule {
     @lazySingleton
     ProductCatalog get catalog => ProductCatalog.create([
       CatalogProduct(id: pid('remove_ads'), kind: ProductKind.nonConsumable),
       CatalogProduct(id: pid('pro_monthly'), kind: ProductKind.subscription),
       CatalogProduct(id: pid('coins_100'), kind: ProductKind.consumable),
     ]).getOrElse((f) => throw StateError('invalid catalog: $f'));

     @lazySingleton
     PurchaseVerifier get verifier => MyServerVerifier(...);
   }
   ```
3. List the module in `lib/di/injection.dart`:
   `externalPackageModulesAfter: [ExternalModule(AppPurchasesPackageModule)]`
4. `fvm dart run build_runner build --workspace` (stop the watcher first).
5. Create the products in App Store Connect and the Play Console with the same
   ids. Then: `loadProducts()` for localised names and prices, `buy(product)`,
   listen to `events`, read `entitlements.owns(id, now: DateTime.now())`, and
   offer `restore()` (the App Store requires a restore button).

## Why a verifier is required

A purchase result on the device can be forged on a rooted or jailbroken
phone. The package therefore never grants anything itself: a purchased or
restored item becomes a `PurchaseProof` and goes to **your** `PurchaseVerifier`,
which should send it to your server, which asks Apple (App Store Server API) or
Google (Play Developer API) whether it is genuine and returns the product and,
for a subscription, the expiry date.

- `VerifiedPurchase` is the only thing that creates an entitlement.
- **Verifier unreachable** (`VerificationFailure.unavailable`): nothing is
  granted and the purchase is left unfinished, so the store delivers it again
  on the next launch; the user is not charged for nothing (Google refunds
  unacknowledged purchases after three days).
- **Proof invalid**: nothing is granted and the purchase is finished.
- A product the app does not sell is never granted.
- `PurchaseProof.toString` hides the receipt or token.

If your app has no server and the unlock is cheap, you can write a verifier
that trusts the store; do it knowingly: it can be bypassed.

## Behaviour

- **Kinds:** `nonConsumable` (kept), `subscription` (owned until the verified
  expiry) and `consumable` (verified and finished, but never an entitlement:
  credit your user's balance on the server when you verify it).
- **Offline:** entitlements are saved in the package's own store, so the app
  works offline; an expired subscription stops counting as owned by its date.
- Purchases interrupted when the app closed are processed at startup, because
  the service listens to the store before `runApp`.
- Never throws: failures are `storeUnavailable`, `productNotFound`, `failed`
  and `verificationFailed`.

## Native setup

Follow the [`in_app_purchase` setup](https://pub.dev/packages/in_app_purchase):
the In-App Purchase capability on iOS/macOS, the billing permission on
Android, and sandbox/test accounts for testing. Purchases do not work in
the simulator without a StoreKit configuration file.

When you opt in, add `PurchasesNamespace.values` to `DataErasureModule` if you
want account deletion to erase the saved entitlements (the store re-grants them
on restore).
