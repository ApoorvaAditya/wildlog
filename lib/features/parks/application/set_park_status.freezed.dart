// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'set_park_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SetParkStatusParams {

 ParkId get parkId; ParkStatus get status;
/// Create a copy of SetParkStatusParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetParkStatusParamsCopyWith<SetParkStatusParams> get copyWith => _$SetParkStatusParamsCopyWithImpl<SetParkStatusParams>(this as SetParkStatusParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SetParkStatusParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetParkStatusParams&&(identical(other.parkId, _this.parkId) || other.parkId == _this.parkId)&&(identical(other.status, _this.status) || other.status == _this.status));
}


@override
int get hashCode {
  final _this = this as SetParkStatusParams;
  return Object.hash(runtimeType,_this.parkId,_this.status);
}

@override
String toString() {
  final _this = this as SetParkStatusParams;
  return 'SetParkStatusParams(parkId: ${_this.parkId}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $SetParkStatusParamsCopyWith<$Res>  {
  factory $SetParkStatusParamsCopyWith(SetParkStatusParams value, $Res Function(SetParkStatusParams) _then) = _$SetParkStatusParamsCopyWithImpl;
@useResult
$Res call({
 ParkId parkId, ParkStatus status
});




}
/// @nodoc
class _$SetParkStatusParamsCopyWithImpl<$Res>
    implements $SetParkStatusParamsCopyWith<$Res> {
  _$SetParkStatusParamsCopyWithImpl(this._self, this._then);

  final SetParkStatusParams _self;
  final $Res Function(SetParkStatusParams) _then;

/// Create a copy of SetParkStatusParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? parkId = null,Object? status = null,}) {
  return _then(SetParkStatusParams(
parkId: null == parkId ? _self.parkId : parkId // ignore: cast_nullable_to_non_nullable
as ParkId,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ParkStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [SetParkStatusParams].
extension SetParkStatusParamsPatterns on SetParkStatusParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SetParkStatusParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SetParkStatusParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SetParkStatusParams value)  $default,){
final _that = this;
switch (_that) {
case _SetParkStatusParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SetParkStatusParams value)?  $default,){
final _that = this;
switch (_that) {
case _SetParkStatusParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ParkId parkId,  ParkStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SetParkStatusParams() when $default != null:
return $default(_that.parkId,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ParkId parkId,  ParkStatus status)  $default,) {final _that = this;
switch (_that) {
case _SetParkStatusParams():
return $default(_that.parkId,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ParkId parkId,  ParkStatus status)?  $default,) {final _that = this;
switch (_that) {
case _SetParkStatusParams() when $default != null:
return $default(_that.parkId,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _SetParkStatusParams implements SetParkStatusParams {
  const _SetParkStatusParams({required this.parkId, required this.status});
  

@override final  ParkId parkId;
@override final  ParkStatus status;

/// Create a copy of SetParkStatusParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetParkStatusParamsCopyWith<_SetParkStatusParams> get copyWith => __$SetParkStatusParamsCopyWithImpl<_SetParkStatusParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetParkStatusParams&&(identical(other.parkId, parkId) || other.parkId == parkId)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,parkId,status);
}

@override
String toString() {
    return 'SetParkStatusParams(parkId: $parkId, status: $status)';
}


}

/// @nodoc
abstract mixin class _$SetParkStatusParamsCopyWith<$Res> implements $SetParkStatusParamsCopyWith<$Res> {
  factory _$SetParkStatusParamsCopyWith(_SetParkStatusParams value, $Res Function(_SetParkStatusParams) _then) = __$SetParkStatusParamsCopyWithImpl;
@override @useResult
$Res call({
 ParkId parkId, ParkStatus status
});




}
/// @nodoc
class __$SetParkStatusParamsCopyWithImpl<$Res>
    implements _$SetParkStatusParamsCopyWith<$Res> {
  __$SetParkStatusParamsCopyWithImpl(this._self, this._then);

  final _SetParkStatusParams _self;
  final $Res Function(_SetParkStatusParams) _then;

/// Create a copy of SetParkStatusParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? parkId = null,Object? status = null,}) {
  return _then(_SetParkStatusParams(
parkId: null == parkId ? _self.parkId : parkId // ignore: cast_nullable_to_non_nullable
as ParkId,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ParkStatus,
  ));
}


}

// dart format on
