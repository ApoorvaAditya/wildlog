// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offline_cache.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CacheKey {

 String get value;



@override
bool operator ==(Object other) {
  final _this = this as CacheKey;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CacheKey&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as CacheKey;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as CacheKey;
  return 'CacheKey(value: ${_this.value})';
}


}





/// @nodoc


class _CacheKey extends CacheKey {
  const _CacheKey(this.value): super._();
  

@override final  String value;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CacheKey&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'CacheKey._internal(value: $value)';
}


}




/// @nodoc
mixin _$CacheEntry {

 String get payload; DateTime get fetchedAt;
/// Create a copy of CacheEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CacheEntryCopyWith<CacheEntry> get copyWith => _$CacheEntryCopyWithImpl<CacheEntry>(this as CacheEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CacheEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CacheEntry&&(identical(other.payload, _this.payload) || other.payload == _this.payload)&&(identical(other.fetchedAt, _this.fetchedAt) || other.fetchedAt == _this.fetchedAt));
}


@override
int get hashCode {
  final _this = this as CacheEntry;
  return Object.hash(runtimeType,_this.payload,_this.fetchedAt);
}

@override
String toString() {
  final _this = this as CacheEntry;
  return 'CacheEntry(payload: ${_this.payload}, fetchedAt: ${_this.fetchedAt})';
}


}

/// @nodoc
abstract mixin class $CacheEntryCopyWith<$Res>  {
  factory $CacheEntryCopyWith(CacheEntry value, $Res Function(CacheEntry) _then) = _$CacheEntryCopyWithImpl;
@useResult
$Res call({
 String payload, DateTime fetchedAt
});




}
/// @nodoc
class _$CacheEntryCopyWithImpl<$Res>
    implements $CacheEntryCopyWith<$Res> {
  _$CacheEntryCopyWithImpl(this._self, this._then);

  final CacheEntry _self;
  final $Res Function(CacheEntry) _then;

/// Create a copy of CacheEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? payload = null,Object? fetchedAt = null,}) {
  return _then(CacheEntry(
payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as String,fetchedAt: null == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CacheEntry].
extension CacheEntryPatterns on CacheEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CacheEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CacheEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CacheEntry value)  $default,){
final _that = this;
switch (_that) {
case _CacheEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CacheEntry value)?  $default,){
final _that = this;
switch (_that) {
case _CacheEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String payload,  DateTime fetchedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CacheEntry() when $default != null:
return $default(_that.payload,_that.fetchedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String payload,  DateTime fetchedAt)  $default,) {final _that = this;
switch (_that) {
case _CacheEntry():
return $default(_that.payload,_that.fetchedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String payload,  DateTime fetchedAt)?  $default,) {final _that = this;
switch (_that) {
case _CacheEntry() when $default != null:
return $default(_that.payload,_that.fetchedAt);case _:
  return null;

}
}

}

/// @nodoc


class _CacheEntry implements CacheEntry {
  const _CacheEntry({required this.payload, required this.fetchedAt});
  

@override final  String payload;
@override final  DateTime fetchedAt;

/// Create a copy of CacheEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CacheEntryCopyWith<_CacheEntry> get copyWith => __$CacheEntryCopyWithImpl<_CacheEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CacheEntry&&(identical(other.payload, payload) || other.payload == payload)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,payload,fetchedAt);
}

@override
String toString() {
    return 'CacheEntry(payload: $payload, fetchedAt: $fetchedAt)';
}


}

/// @nodoc
abstract mixin class _$CacheEntryCopyWith<$Res> implements $CacheEntryCopyWith<$Res> {
  factory _$CacheEntryCopyWith(_CacheEntry value, $Res Function(_CacheEntry) _then) = __$CacheEntryCopyWithImpl;
@override @useResult
$Res call({
 String payload, DateTime fetchedAt
});




}
/// @nodoc
class __$CacheEntryCopyWithImpl<$Res>
    implements _$CacheEntryCopyWith<$Res> {
  __$CacheEntryCopyWithImpl(this._self, this._then);

  final _CacheEntry _self;
  final $Res Function(_CacheEntry) _then;

/// Create a copy of CacheEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? payload = null,Object? fetchedAt = null,}) {
  return _then(_CacheEntry(
payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as String,fetchedAt: null == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
