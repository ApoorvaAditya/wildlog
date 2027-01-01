// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'change_park_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChangeParkPlanParams {

 ParkId get parkId; Option<VisitNotes> get text;
/// Create a copy of ChangeParkPlanParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeParkPlanParamsCopyWith<ChangeParkPlanParams> get copyWith => _$ChangeParkPlanParamsCopyWithImpl<ChangeParkPlanParams>(this as ChangeParkPlanParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChangeParkPlanParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeParkPlanParams&&(identical(other.parkId, _this.parkId) || other.parkId == _this.parkId)&&(identical(other.text, _this.text) || other.text == _this.text));
}


@override
int get hashCode {
  final _this = this as ChangeParkPlanParams;
  return Object.hash(runtimeType,_this.parkId,_this.text);
}

@override
String toString() {
  final _this = this as ChangeParkPlanParams;
  return 'ChangeParkPlanParams(parkId: ${_this.parkId}, text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $ChangeParkPlanParamsCopyWith<$Res>  {
  factory $ChangeParkPlanParamsCopyWith(ChangeParkPlanParams value, $Res Function(ChangeParkPlanParams) _then) = _$ChangeParkPlanParamsCopyWithImpl;
@useResult
$Res call({
 ParkId parkId, Option<VisitNotes> text
});




}
/// @nodoc
class _$ChangeParkPlanParamsCopyWithImpl<$Res>
    implements $ChangeParkPlanParamsCopyWith<$Res> {
  _$ChangeParkPlanParamsCopyWithImpl(this._self, this._then);

  final ChangeParkPlanParams _self;
  final $Res Function(ChangeParkPlanParams) _then;

/// Create a copy of ChangeParkPlanParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? parkId = null,Object? text = null,}) {
  return _then(ChangeParkPlanParams(
parkId: null == parkId ? _self.parkId : parkId // ignore: cast_nullable_to_non_nullable
as ParkId,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as Option<VisitNotes>,
  ));
}

}


/// Adds pattern-matching-related methods to [ChangeParkPlanParams].
extension ChangeParkPlanParamsPatterns on ChangeParkPlanParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChangeParkPlanParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChangeParkPlanParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChangeParkPlanParams value)  $default,){
final _that = this;
switch (_that) {
case _ChangeParkPlanParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChangeParkPlanParams value)?  $default,){
final _that = this;
switch (_that) {
case _ChangeParkPlanParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ParkId parkId,  Option<VisitNotes> text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChangeParkPlanParams() when $default != null:
return $default(_that.parkId,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ParkId parkId,  Option<VisitNotes> text)  $default,) {final _that = this;
switch (_that) {
case _ChangeParkPlanParams():
return $default(_that.parkId,_that.text);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ParkId parkId,  Option<VisitNotes> text)?  $default,) {final _that = this;
switch (_that) {
case _ChangeParkPlanParams() when $default != null:
return $default(_that.parkId,_that.text);case _:
  return null;

}
}

}

/// @nodoc


class _ChangeParkPlanParams implements ChangeParkPlanParams {
  const _ChangeParkPlanParams({required this.parkId, required this.text});
  

@override final  ParkId parkId;
@override final  Option<VisitNotes> text;

/// Create a copy of ChangeParkPlanParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeParkPlanParamsCopyWith<_ChangeParkPlanParams> get copyWith => __$ChangeParkPlanParamsCopyWithImpl<_ChangeParkPlanParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeParkPlanParams&&(identical(other.parkId, parkId) || other.parkId == parkId)&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode {
    return Object.hash(runtimeType,parkId,text);
}

@override
String toString() {
    return 'ChangeParkPlanParams(parkId: $parkId, text: $text)';
}


}

/// @nodoc
abstract mixin class _$ChangeParkPlanParamsCopyWith<$Res> implements $ChangeParkPlanParamsCopyWith<$Res> {
  factory _$ChangeParkPlanParamsCopyWith(_ChangeParkPlanParams value, $Res Function(_ChangeParkPlanParams) _then) = __$ChangeParkPlanParamsCopyWithImpl;
@override @useResult
$Res call({
 ParkId parkId, Option<VisitNotes> text
});




}
/// @nodoc
class __$ChangeParkPlanParamsCopyWithImpl<$Res>
    implements _$ChangeParkPlanParamsCopyWith<$Res> {
  __$ChangeParkPlanParamsCopyWithImpl(this._self, this._then);

  final _ChangeParkPlanParams _self;
  final $Res Function(_ChangeParkPlanParams) _then;

/// Create a copy of ChangeParkPlanParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? parkId = null,Object? text = null,}) {
  return _then(_ChangeParkPlanParams(
parkId: null == parkId ? _self.parkId : parkId // ignore: cast_nullable_to_non_nullable
as ParkId,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as Option<VisitNotes>,
  ));
}


}

// dart format on
