// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cached.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Cached<T> {

 T get value;
/// Create a copy of Cached
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CachedCopyWith<T, Cached<T>> get copyWith => _$CachedCopyWithImpl<T, Cached<T>>(this as Cached<T>, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Cached<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Cached<T>&&const DeepCollectionEquality().equals(other.value, _this.value));
}


@override
int get hashCode {
  final _this = this as Cached<T>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.value));
}

@override
String toString() {
  final _this = this as Cached<T>;
  return 'Cached<$T>(value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $CachedCopyWith<T,$Res>  {
  factory $CachedCopyWith(Cached<T> value, $Res Function(Cached<T>) _then) = _$CachedCopyWithImpl;
@useResult
$Res call({
 T value
});




}
/// @nodoc
class _$CachedCopyWithImpl<T,$Res>
    implements $CachedCopyWith<T, $Res> {
  _$CachedCopyWithImpl(this._self, this._then);

  final Cached<T> _self;
  final $Res Function(Cached<T>) _then;

/// Create a copy of Cached
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = freezed,}) {
  return _then(_self.copyWith(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,
  ));
}

}


/// Adds pattern-matching-related methods to [Cached].
extension CachedPatterns<T> on Cached<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CachedFresh<T> value)?  fresh,TResult Function( CachedStale<T> value)?  stale,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CachedFresh() when fresh != null:
return fresh(_that);case CachedStale() when stale != null:
return stale(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CachedFresh<T> value)  fresh,required TResult Function( CachedStale<T> value)  stale,}){
final _that = this;
switch (_that) {
case CachedFresh():
return fresh(_that);case CachedStale():
return stale(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CachedFresh<T> value)?  fresh,TResult? Function( CachedStale<T> value)?  stale,}){
final _that = this;
switch (_that) {
case CachedFresh() when fresh != null:
return fresh(_that);case CachedStale() when stale != null:
return stale(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( T value)?  fresh,TResult Function( T value,  DateTime cachedAt)?  stale,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CachedFresh() when fresh != null:
return fresh(_that.value);case CachedStale() when stale != null:
return stale(_that.value,_that.cachedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( T value)  fresh,required TResult Function( T value,  DateTime cachedAt)  stale,}) {final _that = this;
switch (_that) {
case CachedFresh():
return fresh(_that.value);case CachedStale():
return stale(_that.value,_that.cachedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( T value)?  fresh,TResult? Function( T value,  DateTime cachedAt)?  stale,}) {final _that = this;
switch (_that) {
case CachedFresh() when fresh != null:
return fresh(_that.value);case CachedStale() when stale != null:
return stale(_that.value,_that.cachedAt);case _:
  return null;

}
}

}

/// @nodoc


class CachedFresh<T> implements Cached<T> {
  const CachedFresh(this.value);
  

@override final  T value;

/// Create a copy of Cached
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CachedFreshCopyWith<T, CachedFresh<T>> get copyWith => _$CachedFreshCopyWithImpl<T, CachedFresh<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CachedFresh<T>&&const DeepCollectionEquality().equals(other.value, value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(value));
}

@override
String toString() {
    return 'Cached<$T>.fresh(value: $value)';
}


}

/// @nodoc
abstract mixin class $CachedFreshCopyWith<T,$Res> implements $CachedCopyWith<T, $Res> {
  factory $CachedFreshCopyWith(CachedFresh<T> value, $Res Function(CachedFresh<T>) _then) = _$CachedFreshCopyWithImpl;
@override @useResult
$Res call({
 T value
});




}
/// @nodoc
class _$CachedFreshCopyWithImpl<T,$Res>
    implements $CachedFreshCopyWith<T, $Res> {
  _$CachedFreshCopyWithImpl(this._self, this._then);

  final CachedFresh<T> _self;
  final $Res Function(CachedFresh<T>) _then;

/// Create a copy of Cached
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,}) {
  return _then(CachedFresh<T>(
freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

/// @nodoc


class CachedStale<T> implements Cached<T> {
  const CachedStale(this.value, this.cachedAt);
  

@override final  T value;
 final  DateTime cachedAt;

/// Create a copy of Cached
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CachedStaleCopyWith<T, CachedStale<T>> get copyWith => _$CachedStaleCopyWithImpl<T, CachedStale<T>>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CachedStale<T>&&const DeepCollectionEquality().equals(other.value, value)&&(identical(other.cachedAt, cachedAt) || other.cachedAt == cachedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(value),cachedAt);
}

@override
String toString() {
    return 'Cached<$T>.stale(value: $value, cachedAt: $cachedAt)';
}


}

/// @nodoc
abstract mixin class $CachedStaleCopyWith<T,$Res> implements $CachedCopyWith<T, $Res> {
  factory $CachedStaleCopyWith(CachedStale<T> value, $Res Function(CachedStale<T>) _then) = _$CachedStaleCopyWithImpl;
@override @useResult
$Res call({
 T value, DateTime cachedAt
});




}
/// @nodoc
class _$CachedStaleCopyWithImpl<T,$Res>
    implements $CachedStaleCopyWith<T, $Res> {
  _$CachedStaleCopyWithImpl(this._self, this._then);

  final CachedStale<T> _self;
  final $Res Function(CachedStale<T>) _then;

/// Create a copy of Cached
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,Object? cachedAt = null,}) {
  return _then(CachedStale<T>(
freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as T,null == cachedAt ? _self.cachedAt : cachedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
