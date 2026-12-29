// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductId {

 String get value;



@override
bool operator ==(Object other) {
  final _this = this as ProductId;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductId&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as ProductId;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as ProductId;
  return 'ProductId(value: ${_this.value})';
}


}





/// @nodoc


class _ProductId extends ProductId {
  const _ProductId(this.value): super._();
  

@override final  String value;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductId&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'ProductId._internal(value: $value)';
}


}




/// @nodoc
mixin _$CatalogProduct {

 ProductId get id; ProductKind get kind;
/// Create a copy of CatalogProduct
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogProductCopyWith<CatalogProduct> get copyWith => _$CatalogProductCopyWithImpl<CatalogProduct>(this as CatalogProduct, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CatalogProduct;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogProduct&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.kind, _this.kind) || other.kind == _this.kind));
}


@override
int get hashCode {
  final _this = this as CatalogProduct;
  return Object.hash(runtimeType,_this.id,_this.kind);
}

@override
String toString() {
  final _this = this as CatalogProduct;
  return 'CatalogProduct(id: ${_this.id}, kind: ${_this.kind})';
}


}

/// @nodoc
abstract mixin class $CatalogProductCopyWith<$Res>  {
  factory $CatalogProductCopyWith(CatalogProduct value, $Res Function(CatalogProduct) _then) = _$CatalogProductCopyWithImpl;
@useResult
$Res call({
 ProductId id, ProductKind kind
});




}
/// @nodoc
class _$CatalogProductCopyWithImpl<$Res>
    implements $CatalogProductCopyWith<$Res> {
  _$CatalogProductCopyWithImpl(this._self, this._then);

  final CatalogProduct _self;
  final $Res Function(CatalogProduct) _then;

/// Create a copy of CatalogProduct
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? kind = null,}) {
  return _then(CatalogProduct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ProductId,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ProductKind,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogProduct].
extension CatalogProductPatterns on CatalogProduct {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogProduct value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogProduct() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogProduct value)  $default,){
final _that = this;
switch (_that) {
case _CatalogProduct():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogProduct value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogProduct() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductId id,  ProductKind kind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogProduct() when $default != null:
return $default(_that.id,_that.kind);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductId id,  ProductKind kind)  $default,) {final _that = this;
switch (_that) {
case _CatalogProduct():
return $default(_that.id,_that.kind);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductId id,  ProductKind kind)?  $default,) {final _that = this;
switch (_that) {
case _CatalogProduct() when $default != null:
return $default(_that.id,_that.kind);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogProduct implements CatalogProduct {
  const _CatalogProduct({required this.id, required this.kind});
  

@override final  ProductId id;
@override final  ProductKind kind;

/// Create a copy of CatalogProduct
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogProductCopyWith<_CatalogProduct> get copyWith => __$CatalogProductCopyWithImpl<_CatalogProduct>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogProduct&&(identical(other.id, id) || other.id == id)&&(identical(other.kind, kind) || other.kind == kind));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,kind);
}

@override
String toString() {
    return 'CatalogProduct(id: $id, kind: $kind)';
}


}

/// @nodoc
abstract mixin class _$CatalogProductCopyWith<$Res> implements $CatalogProductCopyWith<$Res> {
  factory _$CatalogProductCopyWith(_CatalogProduct value, $Res Function(_CatalogProduct) _then) = __$CatalogProductCopyWithImpl;
@override @useResult
$Res call({
 ProductId id, ProductKind kind
});




}
/// @nodoc
class __$CatalogProductCopyWithImpl<$Res>
    implements _$CatalogProductCopyWith<$Res> {
  __$CatalogProductCopyWithImpl(this._self, this._then);

  final _CatalogProduct _self;
  final $Res Function(_CatalogProduct) _then;

/// Create a copy of CatalogProduct
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? kind = null,}) {
  return _then(_CatalogProduct(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ProductId,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ProductKind,
  ));
}


}

/// @nodoc
mixin _$ProductCatalog {

 NonEmptyList<CatalogProduct> get products;



@override
bool operator ==(Object other) {
  final _this = this as ProductCatalog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductCatalog&&(identical(other.products, _this.products) || other.products == _this.products));
}


@override
int get hashCode {
  final _this = this as ProductCatalog;
  return Object.hash(runtimeType,_this.products);
}

@override
String toString() {
  final _this = this as ProductCatalog;
  return 'ProductCatalog(products: ${_this.products})';
}


}





/// @nodoc


class _ProductCatalog extends ProductCatalog {
  const _ProductCatalog(this.products): super._();
  

@override final  NonEmptyList<CatalogProduct> products;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductCatalog&&(identical(other.products, products) || other.products == products));
}


@override
int get hashCode {
    return Object.hash(runtimeType,products);
}

@override
String toString() {
    return 'ProductCatalog._internal(products: $products)';
}


}




/// @nodoc
mixin _$StoreProduct {

 CatalogProduct get product; String get title; String get description; String get price;
/// Create a copy of StoreProduct
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreProductCopyWith<StoreProduct> get copyWith => _$StoreProductCopyWithImpl<StoreProduct>(this as StoreProduct, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StoreProduct;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreProduct&&(identical(other.product, _this.product) || other.product == _this.product)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.price, _this.price) || other.price == _this.price));
}


@override
int get hashCode {
  final _this = this as StoreProduct;
  return Object.hash(runtimeType,_this.product,_this.title,_this.description,_this.price);
}

@override
String toString() {
  final _this = this as StoreProduct;
  return 'StoreProduct(product: ${_this.product}, title: ${_this.title}, description: ${_this.description}, price: ${_this.price})';
}


}

/// @nodoc
abstract mixin class $StoreProductCopyWith<$Res>  {
  factory $StoreProductCopyWith(StoreProduct value, $Res Function(StoreProduct) _then) = _$StoreProductCopyWithImpl;
@useResult
$Res call({
 CatalogProduct product, String title, String description, String price
});


$CatalogProductCopyWith<$Res> get product;

}
/// @nodoc
class _$StoreProductCopyWithImpl<$Res>
    implements $StoreProductCopyWith<$Res> {
  _$StoreProductCopyWithImpl(this._self, this._then);

  final StoreProduct _self;
  final $Res Function(StoreProduct) _then;

/// Create a copy of StoreProduct
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? product = null,Object? title = null,Object? description = null,Object? price = null,}) {
  return _then(StoreProduct(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as CatalogProduct,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of StoreProduct
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogProductCopyWith<$Res> get product {
  
  return $CatalogProductCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}


/// Adds pattern-matching-related methods to [StoreProduct].
extension StoreProductPatterns on StoreProduct {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreProduct value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreProduct() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreProduct value)  $default,){
final _that = this;
switch (_that) {
case _StoreProduct():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreProduct value)?  $default,){
final _that = this;
switch (_that) {
case _StoreProduct() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CatalogProduct product,  String title,  String description,  String price)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreProduct() when $default != null:
return $default(_that.product,_that.title,_that.description,_that.price);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CatalogProduct product,  String title,  String description,  String price)  $default,) {final _that = this;
switch (_that) {
case _StoreProduct():
return $default(_that.product,_that.title,_that.description,_that.price);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CatalogProduct product,  String title,  String description,  String price)?  $default,) {final _that = this;
switch (_that) {
case _StoreProduct() when $default != null:
return $default(_that.product,_that.title,_that.description,_that.price);case _:
  return null;

}
}

}

/// @nodoc


class _StoreProduct implements StoreProduct {
  const _StoreProduct({required this.product, required this.title, required this.description, required this.price});
  

@override final  CatalogProduct product;
@override final  String title;
@override final  String description;
@override final  String price;

/// Create a copy of StoreProduct
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreProductCopyWith<_StoreProduct> get copyWith => __$StoreProductCopyWithImpl<_StoreProduct>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreProduct&&(identical(other.product, product) || other.product == product)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price));
}


@override
int get hashCode {
    return Object.hash(runtimeType,product,title,description,price);
}

@override
String toString() {
    return 'StoreProduct(product: $product, title: $title, description: $description, price: $price)';
}


}

/// @nodoc
abstract mixin class _$StoreProductCopyWith<$Res> implements $StoreProductCopyWith<$Res> {
  factory _$StoreProductCopyWith(_StoreProduct value, $Res Function(_StoreProduct) _then) = __$StoreProductCopyWithImpl;
@override @useResult
$Res call({
 CatalogProduct product, String title, String description, String price
});


@override $CatalogProductCopyWith<$Res> get product;

}
/// @nodoc
class __$StoreProductCopyWithImpl<$Res>
    implements _$StoreProductCopyWith<$Res> {
  __$StoreProductCopyWithImpl(this._self, this._then);

  final _StoreProduct _self;
  final $Res Function(_StoreProduct) _then;

/// Create a copy of StoreProduct
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? product = null,Object? title = null,Object? description = null,Object? price = null,}) {
  return _then(_StoreProduct(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as CatalogProduct,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of StoreProduct
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogProductCopyWith<$Res> get product {
  
  return $CatalogProductCopyWith<$Res>(_self.product, (value) {
    return _then(_self.copyWith(product: value));
  });
}
}

// dart format on
