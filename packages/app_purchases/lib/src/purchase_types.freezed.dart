// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchase_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PurchaseProof {

 ProductId get product; String get serverData; String get store; Option<String> get transactionId;



@override
bool operator ==(Object other) {
  final _this = this as PurchaseProof;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseProof&&(identical(other.product, _this.product) || other.product == _this.product)&&(identical(other.serverData, _this.serverData) || other.serverData == _this.serverData)&&(identical(other.store, _this.store) || other.store == _this.store)&&(identical(other.transactionId, _this.transactionId) || other.transactionId == _this.transactionId));
}


@override
int get hashCode {
  final _this = this as PurchaseProof;
  return Object.hash(runtimeType,_this.product,_this.serverData,_this.store,_this.transactionId);
}



}




/// Adds pattern-matching-related methods to [PurchaseProof].
extension PurchaseProofPatterns on PurchaseProof {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _PurchaseProof value)?  fromStore,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PurchaseProof() when fromStore != null:
return fromStore(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _PurchaseProof value)  fromStore,}){
final _that = this;
switch (_that) {
case _PurchaseProof():
return fromStore(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _PurchaseProof value)?  fromStore,}){
final _that = this;
switch (_that) {
case _PurchaseProof() when fromStore != null:
return fromStore(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ProductId product,  String serverData,  String store,  Option<String> transactionId)?  fromStore,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PurchaseProof() when fromStore != null:
return fromStore(_that.product,_that.serverData,_that.store,_that.transactionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ProductId product,  String serverData,  String store,  Option<String> transactionId)  fromStore,}) {final _that = this;
switch (_that) {
case _PurchaseProof():
return fromStore(_that.product,_that.serverData,_that.store,_that.transactionId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ProductId product,  String serverData,  String store,  Option<String> transactionId)?  fromStore,}) {final _that = this;
switch (_that) {
case _PurchaseProof() when fromStore != null:
return fromStore(_that.product,_that.serverData,_that.store,_that.transactionId);case _:
  return null;

}
}

}

/// @nodoc


class _PurchaseProof extends PurchaseProof {
  const _PurchaseProof({required this.product, required this.serverData, required this.store, required this.transactionId}): super._();
  

@override final  ProductId product;
@override final  String serverData;
@override final  String store;
@override final  Option<String> transactionId;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PurchaseProof&&(identical(other.product, product) || other.product == product)&&(identical(other.serverData, serverData) || other.serverData == serverData)&&(identical(other.store, store) || other.store == store)&&(identical(other.transactionId, transactionId) || other.transactionId == transactionId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,product,serverData,store,transactionId);
}



}




/// @nodoc
mixin _$VerifiedPurchase {

 ProductId get product; Option<DateTime> get expiresAt;
/// Create a copy of VerifiedPurchase
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerifiedPurchaseCopyWith<VerifiedPurchase> get copyWith => _$VerifiedPurchaseCopyWithImpl<VerifiedPurchase>(this as VerifiedPurchase, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VerifiedPurchase;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerifiedPurchase&&(identical(other.product, _this.product) || other.product == _this.product)&&(identical(other.expiresAt, _this.expiresAt) || other.expiresAt == _this.expiresAt));
}


@override
int get hashCode {
  final _this = this as VerifiedPurchase;
  return Object.hash(runtimeType,_this.product,_this.expiresAt);
}

@override
String toString() {
  final _this = this as VerifiedPurchase;
  return 'VerifiedPurchase(product: ${_this.product}, expiresAt: ${_this.expiresAt})';
}


}

/// @nodoc
abstract mixin class $VerifiedPurchaseCopyWith<$Res>  {
  factory $VerifiedPurchaseCopyWith(VerifiedPurchase value, $Res Function(VerifiedPurchase) _then) = _$VerifiedPurchaseCopyWithImpl;
@useResult
$Res call({
 ProductId product, Option<DateTime> expiresAt
});




}
/// @nodoc
class _$VerifiedPurchaseCopyWithImpl<$Res>
    implements $VerifiedPurchaseCopyWith<$Res> {
  _$VerifiedPurchaseCopyWithImpl(this._self, this._then);

  final VerifiedPurchase _self;
  final $Res Function(VerifiedPurchase) _then;

/// Create a copy of VerifiedPurchase
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? product = null,Object? expiresAt = null,}) {
  return _then(VerifiedPurchase(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductId,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as Option<DateTime>,
  ));
}

}


/// Adds pattern-matching-related methods to [VerifiedPurchase].
extension VerifiedPurchasePatterns on VerifiedPurchase {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerifiedPurchase value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerifiedPurchase() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerifiedPurchase value)  $default,){
final _that = this;
switch (_that) {
case _VerifiedPurchase():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerifiedPurchase value)?  $default,){
final _that = this;
switch (_that) {
case _VerifiedPurchase() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductId product,  Option<DateTime> expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerifiedPurchase() when $default != null:
return $default(_that.product,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductId product,  Option<DateTime> expiresAt)  $default,) {final _that = this;
switch (_that) {
case _VerifiedPurchase():
return $default(_that.product,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductId product,  Option<DateTime> expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _VerifiedPurchase() when $default != null:
return $default(_that.product,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc


class _VerifiedPurchase implements VerifiedPurchase {
  const _VerifiedPurchase({required this.product, required this.expiresAt});
  

@override final  ProductId product;
@override final  Option<DateTime> expiresAt;

/// Create a copy of VerifiedPurchase
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerifiedPurchaseCopyWith<_VerifiedPurchase> get copyWith => __$VerifiedPurchaseCopyWithImpl<_VerifiedPurchase>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerifiedPurchase&&(identical(other.product, product) || other.product == product)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,product,expiresAt);
}

@override
String toString() {
    return 'VerifiedPurchase(product: $product, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$VerifiedPurchaseCopyWith<$Res> implements $VerifiedPurchaseCopyWith<$Res> {
  factory _$VerifiedPurchaseCopyWith(_VerifiedPurchase value, $Res Function(_VerifiedPurchase) _then) = __$VerifiedPurchaseCopyWithImpl;
@override @useResult
$Res call({
 ProductId product, Option<DateTime> expiresAt
});




}
/// @nodoc
class __$VerifiedPurchaseCopyWithImpl<$Res>
    implements _$VerifiedPurchaseCopyWith<$Res> {
  __$VerifiedPurchaseCopyWithImpl(this._self, this._then);

  final _VerifiedPurchase _self;
  final $Res Function(_VerifiedPurchase) _then;

/// Create a copy of VerifiedPurchase
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? product = null,Object? expiresAt = null,}) {
  return _then(_VerifiedPurchase(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductId,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as Option<DateTime>,
  ));
}


}

/// @nodoc
mixin _$VerificationFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VerificationFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VerificationFailure()';
}


}

/// @nodoc
class $VerificationFailureCopyWith<$Res>  {
$VerificationFailureCopyWith(VerificationFailure _, $Res Function(VerificationFailure) __);
}


/// Adds pattern-matching-related methods to [VerificationFailure].
extension VerificationFailurePatterns on VerificationFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( VerificationUnavailable value)?  unavailable,TResult Function( VerificationInvalid value)?  invalid,required TResult orElse(),}){
final _that = this;
switch (_that) {
case VerificationUnavailable() when unavailable != null:
return unavailable(_that);case VerificationInvalid() when invalid != null:
return invalid(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( VerificationUnavailable value)  unavailable,required TResult Function( VerificationInvalid value)  invalid,}){
final _that = this;
switch (_that) {
case VerificationUnavailable():
return unavailable(_that);case VerificationInvalid():
return invalid(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( VerificationUnavailable value)?  unavailable,TResult? Function( VerificationInvalid value)?  invalid,}){
final _that = this;
switch (_that) {
case VerificationUnavailable() when unavailable != null:
return unavailable(_that);case VerificationInvalid() when invalid != null:
return invalid(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unavailable,TResult Function()?  invalid,required TResult orElse(),}) {final _that = this;
switch (_that) {
case VerificationUnavailable() when unavailable != null:
return unavailable();case VerificationInvalid() when invalid != null:
return invalid();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unavailable,required TResult Function()  invalid,}) {final _that = this;
switch (_that) {
case VerificationUnavailable():
return unavailable();case VerificationInvalid():
return invalid();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unavailable,TResult? Function()?  invalid,}) {final _that = this;
switch (_that) {
case VerificationUnavailable() when unavailable != null:
return unavailable();case VerificationInvalid() when invalid != null:
return invalid();case _:
  return null;

}
}

}

/// @nodoc


class VerificationUnavailable implements VerificationFailure {
  const VerificationUnavailable();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VerificationUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VerificationFailure.unavailable()';
}


}




/// @nodoc


class VerificationInvalid implements VerificationFailure {
  const VerificationInvalid();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VerificationInvalid);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VerificationFailure.invalid()';
}


}




/// @nodoc
mixin _$PurchaseFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PurchaseFailure()';
}


}

/// @nodoc
class $PurchaseFailureCopyWith<$Res>  {
$PurchaseFailureCopyWith(PurchaseFailure _, $Res Function(PurchaseFailure) __);
}


/// Adds pattern-matching-related methods to [PurchaseFailure].
extension PurchaseFailurePatterns on PurchaseFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PurchaseStoreUnavailable value)?  storeUnavailable,TResult Function( PurchaseProductNotFound value)?  productNotFound,TResult Function( PurchaseFailed value)?  failed,TResult Function( PurchaseVerificationFailed value)?  verificationFailed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PurchaseStoreUnavailable() when storeUnavailable != null:
return storeUnavailable(_that);case PurchaseProductNotFound() when productNotFound != null:
return productNotFound(_that);case PurchaseFailed() when failed != null:
return failed(_that);case PurchaseVerificationFailed() when verificationFailed != null:
return verificationFailed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PurchaseStoreUnavailable value)  storeUnavailable,required TResult Function( PurchaseProductNotFound value)  productNotFound,required TResult Function( PurchaseFailed value)  failed,required TResult Function( PurchaseVerificationFailed value)  verificationFailed,}){
final _that = this;
switch (_that) {
case PurchaseStoreUnavailable():
return storeUnavailable(_that);case PurchaseProductNotFound():
return productNotFound(_that);case PurchaseFailed():
return failed(_that);case PurchaseVerificationFailed():
return verificationFailed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PurchaseStoreUnavailable value)?  storeUnavailable,TResult? Function( PurchaseProductNotFound value)?  productNotFound,TResult? Function( PurchaseFailed value)?  failed,TResult? Function( PurchaseVerificationFailed value)?  verificationFailed,}){
final _that = this;
switch (_that) {
case PurchaseStoreUnavailable() when storeUnavailable != null:
return storeUnavailable(_that);case PurchaseProductNotFound() when productNotFound != null:
return productNotFound(_that);case PurchaseFailed() when failed != null:
return failed(_that);case PurchaseVerificationFailed() when verificationFailed != null:
return verificationFailed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  storeUnavailable,TResult Function()?  productNotFound,TResult Function()?  failed,TResult Function()?  verificationFailed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PurchaseStoreUnavailable() when storeUnavailable != null:
return storeUnavailable();case PurchaseProductNotFound() when productNotFound != null:
return productNotFound();case PurchaseFailed() when failed != null:
return failed();case PurchaseVerificationFailed() when verificationFailed != null:
return verificationFailed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  storeUnavailable,required TResult Function()  productNotFound,required TResult Function()  failed,required TResult Function()  verificationFailed,}) {final _that = this;
switch (_that) {
case PurchaseStoreUnavailable():
return storeUnavailable();case PurchaseProductNotFound():
return productNotFound();case PurchaseFailed():
return failed();case PurchaseVerificationFailed():
return verificationFailed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  storeUnavailable,TResult? Function()?  productNotFound,TResult? Function()?  failed,TResult? Function()?  verificationFailed,}) {final _that = this;
switch (_that) {
case PurchaseStoreUnavailable() when storeUnavailable != null:
return storeUnavailable();case PurchaseProductNotFound() when productNotFound != null:
return productNotFound();case PurchaseFailed() when failed != null:
return failed();case PurchaseVerificationFailed() when verificationFailed != null:
return verificationFailed();case _:
  return null;

}
}

}

/// @nodoc


class PurchaseStoreUnavailable implements PurchaseFailure {
  const PurchaseStoreUnavailable();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseStoreUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PurchaseFailure.storeUnavailable()';
}


}




/// @nodoc


class PurchaseProductNotFound implements PurchaseFailure {
  const PurchaseProductNotFound();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseProductNotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PurchaseFailure.productNotFound()';
}


}




/// @nodoc


class PurchaseFailed implements PurchaseFailure {
  const PurchaseFailed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseFailed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PurchaseFailure.failed()';
}


}




/// @nodoc


class PurchaseVerificationFailed implements PurchaseFailure {
  const PurchaseVerificationFailed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseVerificationFailed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PurchaseFailure.verificationFailed()';
}


}




/// @nodoc
mixin _$PurchaseEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PurchaseEvent()';
}


}

/// @nodoc
class $PurchaseEventCopyWith<$Res>  {
$PurchaseEventCopyWith(PurchaseEvent _, $Res Function(PurchaseEvent) __);
}


/// Adds pattern-matching-related methods to [PurchaseEvent].
extension PurchaseEventPatterns on PurchaseEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PurchasePending value)?  pending,TResult Function( PurchasePurchased value)?  purchased,TResult Function( PurchaseRestored value)?  restored,TResult Function( PurchaseCancelled value)?  cancelled,TResult Function( PurchaseFailedEvent value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PurchasePending() when pending != null:
return pending(_that);case PurchasePurchased() when purchased != null:
return purchased(_that);case PurchaseRestored() when restored != null:
return restored(_that);case PurchaseCancelled() when cancelled != null:
return cancelled(_that);case PurchaseFailedEvent() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PurchasePending value)  pending,required TResult Function( PurchasePurchased value)  purchased,required TResult Function( PurchaseRestored value)  restored,required TResult Function( PurchaseCancelled value)  cancelled,required TResult Function( PurchaseFailedEvent value)  failed,}){
final _that = this;
switch (_that) {
case PurchasePending():
return pending(_that);case PurchasePurchased():
return purchased(_that);case PurchaseRestored():
return restored(_that);case PurchaseCancelled():
return cancelled(_that);case PurchaseFailedEvent():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PurchasePending value)?  pending,TResult? Function( PurchasePurchased value)?  purchased,TResult? Function( PurchaseRestored value)?  restored,TResult? Function( PurchaseCancelled value)?  cancelled,TResult? Function( PurchaseFailedEvent value)?  failed,}){
final _that = this;
switch (_that) {
case PurchasePending() when pending != null:
return pending(_that);case PurchasePurchased() when purchased != null:
return purchased(_that);case PurchaseRestored() when restored != null:
return restored(_that);case PurchaseCancelled() when cancelled != null:
return cancelled(_that);case PurchaseFailedEvent() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ProductId product)?  pending,TResult Function( ProductId product)?  purchased,TResult Function( ProductId product)?  restored,TResult Function( ProductId product)?  cancelled,TResult Function( PurchaseFailure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PurchasePending() when pending != null:
return pending(_that.product);case PurchasePurchased() when purchased != null:
return purchased(_that.product);case PurchaseRestored() when restored != null:
return restored(_that.product);case PurchaseCancelled() when cancelled != null:
return cancelled(_that.product);case PurchaseFailedEvent() when failed != null:
return failed(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ProductId product)  pending,required TResult Function( ProductId product)  purchased,required TResult Function( ProductId product)  restored,required TResult Function( ProductId product)  cancelled,required TResult Function( PurchaseFailure failure)  failed,}) {final _that = this;
switch (_that) {
case PurchasePending():
return pending(_that.product);case PurchasePurchased():
return purchased(_that.product);case PurchaseRestored():
return restored(_that.product);case PurchaseCancelled():
return cancelled(_that.product);case PurchaseFailedEvent():
return failed(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ProductId product)?  pending,TResult? Function( ProductId product)?  purchased,TResult? Function( ProductId product)?  restored,TResult? Function( ProductId product)?  cancelled,TResult? Function( PurchaseFailure failure)?  failed,}) {final _that = this;
switch (_that) {
case PurchasePending() when pending != null:
return pending(_that.product);case PurchasePurchased() when purchased != null:
return purchased(_that.product);case PurchaseRestored() when restored != null:
return restored(_that.product);case PurchaseCancelled() when cancelled != null:
return cancelled(_that.product);case PurchaseFailedEvent() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class PurchasePending implements PurchaseEvent {
  const PurchasePending(this.product);
  

 final  ProductId product;

/// Create a copy of PurchaseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchasePendingCopyWith<PurchasePending> get copyWith => _$PurchasePendingCopyWithImpl<PurchasePending>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchasePending&&(identical(other.product, product) || other.product == product));
}


@override
int get hashCode {
    return Object.hash(runtimeType,product);
}

@override
String toString() {
    return 'PurchaseEvent.pending(product: $product)';
}


}

/// @nodoc
abstract mixin class $PurchasePendingCopyWith<$Res> implements $PurchaseEventCopyWith<$Res> {
  factory $PurchasePendingCopyWith(PurchasePending value, $Res Function(PurchasePending) _then) = _$PurchasePendingCopyWithImpl;
@useResult
$Res call({
 ProductId product
});




}
/// @nodoc
class _$PurchasePendingCopyWithImpl<$Res>
    implements $PurchasePendingCopyWith<$Res> {
  _$PurchasePendingCopyWithImpl(this._self, this._then);

  final PurchasePending _self;
  final $Res Function(PurchasePending) _then;

/// Create a copy of PurchaseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? product = null,}) {
  return _then(PurchasePending(
null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductId,
  ));
}


}

/// @nodoc


class PurchasePurchased implements PurchaseEvent {
  const PurchasePurchased(this.product);
  

 final  ProductId product;

/// Create a copy of PurchaseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchasePurchasedCopyWith<PurchasePurchased> get copyWith => _$PurchasePurchasedCopyWithImpl<PurchasePurchased>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchasePurchased&&(identical(other.product, product) || other.product == product));
}


@override
int get hashCode {
    return Object.hash(runtimeType,product);
}

@override
String toString() {
    return 'PurchaseEvent.purchased(product: $product)';
}


}

/// @nodoc
abstract mixin class $PurchasePurchasedCopyWith<$Res> implements $PurchaseEventCopyWith<$Res> {
  factory $PurchasePurchasedCopyWith(PurchasePurchased value, $Res Function(PurchasePurchased) _then) = _$PurchasePurchasedCopyWithImpl;
@useResult
$Res call({
 ProductId product
});




}
/// @nodoc
class _$PurchasePurchasedCopyWithImpl<$Res>
    implements $PurchasePurchasedCopyWith<$Res> {
  _$PurchasePurchasedCopyWithImpl(this._self, this._then);

  final PurchasePurchased _self;
  final $Res Function(PurchasePurchased) _then;

/// Create a copy of PurchaseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? product = null,}) {
  return _then(PurchasePurchased(
null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductId,
  ));
}


}

/// @nodoc


class PurchaseRestored implements PurchaseEvent {
  const PurchaseRestored(this.product);
  

 final  ProductId product;

/// Create a copy of PurchaseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchaseRestoredCopyWith<PurchaseRestored> get copyWith => _$PurchaseRestoredCopyWithImpl<PurchaseRestored>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseRestored&&(identical(other.product, product) || other.product == product));
}


@override
int get hashCode {
    return Object.hash(runtimeType,product);
}

@override
String toString() {
    return 'PurchaseEvent.restored(product: $product)';
}


}

/// @nodoc
abstract mixin class $PurchaseRestoredCopyWith<$Res> implements $PurchaseEventCopyWith<$Res> {
  factory $PurchaseRestoredCopyWith(PurchaseRestored value, $Res Function(PurchaseRestored) _then) = _$PurchaseRestoredCopyWithImpl;
@useResult
$Res call({
 ProductId product
});




}
/// @nodoc
class _$PurchaseRestoredCopyWithImpl<$Res>
    implements $PurchaseRestoredCopyWith<$Res> {
  _$PurchaseRestoredCopyWithImpl(this._self, this._then);

  final PurchaseRestored _self;
  final $Res Function(PurchaseRestored) _then;

/// Create a copy of PurchaseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? product = null,}) {
  return _then(PurchaseRestored(
null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductId,
  ));
}


}

/// @nodoc


class PurchaseCancelled implements PurchaseEvent {
  const PurchaseCancelled(this.product);
  

 final  ProductId product;

/// Create a copy of PurchaseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchaseCancelledCopyWith<PurchaseCancelled> get copyWith => _$PurchaseCancelledCopyWithImpl<PurchaseCancelled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseCancelled&&(identical(other.product, product) || other.product == product));
}


@override
int get hashCode {
    return Object.hash(runtimeType,product);
}

@override
String toString() {
    return 'PurchaseEvent.cancelled(product: $product)';
}


}

/// @nodoc
abstract mixin class $PurchaseCancelledCopyWith<$Res> implements $PurchaseEventCopyWith<$Res> {
  factory $PurchaseCancelledCopyWith(PurchaseCancelled value, $Res Function(PurchaseCancelled) _then) = _$PurchaseCancelledCopyWithImpl;
@useResult
$Res call({
 ProductId product
});




}
/// @nodoc
class _$PurchaseCancelledCopyWithImpl<$Res>
    implements $PurchaseCancelledCopyWith<$Res> {
  _$PurchaseCancelledCopyWithImpl(this._self, this._then);

  final PurchaseCancelled _self;
  final $Res Function(PurchaseCancelled) _then;

/// Create a copy of PurchaseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? product = null,}) {
  return _then(PurchaseCancelled(
null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as ProductId,
  ));
}


}

/// @nodoc


class PurchaseFailedEvent implements PurchaseEvent {
  const PurchaseFailedEvent(this.failure);
  

 final  PurchaseFailure failure;

/// Create a copy of PurchaseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchaseFailedEventCopyWith<PurchaseFailedEvent> get copyWith => _$PurchaseFailedEventCopyWithImpl<PurchaseFailedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseFailedEvent&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PurchaseEvent.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PurchaseFailedEventCopyWith<$Res> implements $PurchaseEventCopyWith<$Res> {
  factory $PurchaseFailedEventCopyWith(PurchaseFailedEvent value, $Res Function(PurchaseFailedEvent) _then) = _$PurchaseFailedEventCopyWithImpl;
@useResult
$Res call({
 PurchaseFailure failure
});


$PurchaseFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$PurchaseFailedEventCopyWithImpl<$Res>
    implements $PurchaseFailedEventCopyWith<$Res> {
  _$PurchaseFailedEventCopyWithImpl(this._self, this._then);

  final PurchaseFailedEvent _self;
  final $Res Function(PurchaseFailedEvent) _then;

/// Create a copy of PurchaseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PurchaseFailedEvent(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as PurchaseFailure,
  ));
}

/// Create a copy of PurchaseEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PurchaseFailureCopyWith<$Res> get failure {
  
  return $PurchaseFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
