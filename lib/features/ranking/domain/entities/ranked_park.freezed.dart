// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ranked_park.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RankedPark {

 Park get park; int get visitCount; int get dayCount;
/// Create a copy of RankedPark
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RankedParkCopyWith<RankedPark> get copyWith => _$RankedParkCopyWithImpl<RankedPark>(this as RankedPark, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RankedPark;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RankedPark&&(identical(other.park, _this.park) || other.park == _this.park)&&(identical(other.visitCount, _this.visitCount) || other.visitCount == _this.visitCount)&&(identical(other.dayCount, _this.dayCount) || other.dayCount == _this.dayCount));
}


@override
int get hashCode {
  final _this = this as RankedPark;
  return Object.hash(runtimeType,_this.park,_this.visitCount,_this.dayCount);
}

@override
String toString() {
  final _this = this as RankedPark;
  return 'RankedPark(park: ${_this.park}, visitCount: ${_this.visitCount}, dayCount: ${_this.dayCount})';
}


}

/// @nodoc
abstract mixin class $RankedParkCopyWith<$Res>  {
  factory $RankedParkCopyWith(RankedPark value, $Res Function(RankedPark) _then) = _$RankedParkCopyWithImpl;
@useResult
$Res call({
 Park park, int visitCount, int dayCount
});


$ParkCopyWith<$Res> get park;

}
/// @nodoc
class _$RankedParkCopyWithImpl<$Res>
    implements $RankedParkCopyWith<$Res> {
  _$RankedParkCopyWithImpl(this._self, this._then);

  final RankedPark _self;
  final $Res Function(RankedPark) _then;

/// Create a copy of RankedPark
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? park = null,Object? visitCount = null,Object? dayCount = null,}) {
  return _then(RankedPark(
park: null == park ? _self.park : park // ignore: cast_nullable_to_non_nullable
as Park,visitCount: null == visitCount ? _self.visitCount : visitCount // ignore: cast_nullable_to_non_nullable
as int,dayCount: null == dayCount ? _self.dayCount : dayCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of RankedPark
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParkCopyWith<$Res> get park {
  
  return $ParkCopyWith<$Res>(_self.park, (value) {
    return _then(_self.copyWith(park: value));
  });
}
}


/// Adds pattern-matching-related methods to [RankedPark].
extension RankedParkPatterns on RankedPark {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RankedPark value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RankedPark() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RankedPark value)  $default,){
final _that = this;
switch (_that) {
case _RankedPark():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RankedPark value)?  $default,){
final _that = this;
switch (_that) {
case _RankedPark() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Park park,  int visitCount,  int dayCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RankedPark() when $default != null:
return $default(_that.park,_that.visitCount,_that.dayCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Park park,  int visitCount,  int dayCount)  $default,) {final _that = this;
switch (_that) {
case _RankedPark():
return $default(_that.park,_that.visitCount,_that.dayCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Park park,  int visitCount,  int dayCount)?  $default,) {final _that = this;
switch (_that) {
case _RankedPark() when $default != null:
return $default(_that.park,_that.visitCount,_that.dayCount);case _:
  return null;

}
}

}

/// @nodoc


class _RankedPark extends RankedPark {
  const _RankedPark({required this.park, required this.visitCount, required this.dayCount}): super._();
  

@override final  Park park;
@override final  int visitCount;
@override final  int dayCount;

/// Create a copy of RankedPark
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RankedParkCopyWith<_RankedPark> get copyWith => __$RankedParkCopyWithImpl<_RankedPark>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RankedPark&&(identical(other.park, park) || other.park == park)&&(identical(other.visitCount, visitCount) || other.visitCount == visitCount)&&(identical(other.dayCount, dayCount) || other.dayCount == dayCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,park,visitCount,dayCount);
}

@override
String toString() {
    return 'RankedPark(park: $park, visitCount: $visitCount, dayCount: $dayCount)';
}


}

/// @nodoc
abstract mixin class _$RankedParkCopyWith<$Res> implements $RankedParkCopyWith<$Res> {
  factory _$RankedParkCopyWith(_RankedPark value, $Res Function(_RankedPark) _then) = __$RankedParkCopyWithImpl;
@override @useResult
$Res call({
 Park park, int visitCount, int dayCount
});


@override $ParkCopyWith<$Res> get park;

}
/// @nodoc
class __$RankedParkCopyWithImpl<$Res>
    implements _$RankedParkCopyWith<$Res> {
  __$RankedParkCopyWithImpl(this._self, this._then);

  final _RankedPark _self;
  final $Res Function(_RankedPark) _then;

/// Create a copy of RankedPark
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? park = null,Object? visitCount = null,Object? dayCount = null,}) {
  return _then(_RankedPark(
park: null == park ? _self.park : park // ignore: cast_nullable_to_non_nullable
as Park,visitCount: null == visitCount ? _self.visitCount : visitCount // ignore: cast_nullable_to_non_nullable
as int,dayCount: null == dayCount ? _self.dayCount : dayCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of RankedPark
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParkCopyWith<$Res> get park {
  
  return $ParkCopyWith<$Res>(_self.park, (value) {
    return _then(_self.copyWith(park: value));
  });
}
}

// dart format on
