import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_types.freezed.dart';

/// A store product identifier as configured in App Store Connect and the Play
/// Console: 1 to 100 letters, digits, `_`, `.` and `-`.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class ProductId with _$ProductId {
  const new _();

  const factory _internal(String value) = _ProductId;

  static final RegExp _pattern = RegExp(r'^[A-Za-z0-9_.-]{1,100}$');

  /// Validates [input].
  static Either<ValueFailure<String>, ProductId> create(String input) =>
      _pattern.hasMatch(input)
      ? right(ProductId._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}

/// How a product is bought and kept.
enum ProductKind {
  /// Bought again and again and used up (coins). Never an entitlement: the
  /// app credits the user's balance after verification.
  consumable,

  /// Bought once and kept forever (unlock, remove ads).
  nonConsumable,

  /// Renews; owned until the verified expiry date.
  subscription,
}

/// A product the app sells.
@freezed
abstract class CatalogProduct with _$CatalogProduct {
  /// Declares that [id] is sold as a [kind] product.
  const factory({required ProductId id, required ProductKind kind}) =
      _CatalogProduct;
}

/// Everything the app sells: at least one product, each id once.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class ProductCatalog with _$ProductCatalog {
  const new _();

  const factory _internal(NonEmptyList<CatalogProduct> products) =
      _ProductCatalog;

  /// Validates [products] (not empty, distinct ids).
  static Either<ValueFailure<int>, ProductCatalog> create(
    List<CatalogProduct> products,
  ) {
    if (products.map((p) => p.id).toSet().length != products.length) {
      return left(ValueFailure.invalidFormat(failedValue: products.length));
    }
    return NonEmptyList.fromList(products).match(
      () => left(const ValueFailure.belowMinimum(failedValue: 0, min: 1)),
      (list) => right(ProductCatalog._internal(list)),
    );
  }

  /// The product with [id], if the app sells it.
  Option<CatalogProduct> find(ProductId id) =>
      Option.fromNullable(products.items.where((p) => p.id == id).firstOrNull);
}

/// A product as the store describes it right now (localised name and price).
@freezed
abstract class StoreProduct with _$StoreProduct {
  /// Creates a store product.
  const factory({
    required CatalogProduct product,
    required String title,
    required String description,
    required String price,
  }) = _StoreProduct;
}
