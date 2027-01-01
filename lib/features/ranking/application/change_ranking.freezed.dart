// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'change_ranking.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChangeRankingParams {

 CountryCode get country; RankingChange get change;
/// Create a copy of ChangeRankingParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangeRankingParamsCopyWith<ChangeRankingParams> get copyWith => _$ChangeRankingParamsCopyWithImpl<ChangeRankingParams>(this as ChangeRankingParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChangeRankingParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangeRankingParams&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.change, _this.change) || other.change == _this.change));
}


@override
int get hashCode {
  final _this = this as ChangeRankingParams;
  return Object.hash(runtimeType,_this.country,_this.change);
}

@override
String toString() {
  final _this = this as ChangeRankingParams;
  return 'ChangeRankingParams(country: ${_this.country}, change: ${_this.change})';
}


}

/// @nodoc
abstract mixin class $ChangeRankingParamsCopyWith<$Res>  {
  factory $ChangeRankingParamsCopyWith(ChangeRankingParams value, $Res Function(ChangeRankingParams) _then) = _$ChangeRankingParamsCopyWithImpl;
@useResult
$Res call({
 CountryCode country, RankingChange change
});


$RankingChangeCopyWith<$Res> get change;

}
/// @nodoc
class _$ChangeRankingParamsCopyWithImpl<$Res>
    implements $ChangeRankingParamsCopyWith<$Res> {
  _$ChangeRankingParamsCopyWithImpl(this._self, this._then);

  final ChangeRankingParams _self;
  final $Res Function(ChangeRankingParams) _then;

/// Create a copy of ChangeRankingParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? country = null,Object? change = null,}) {
  return _then(ChangeRankingParams(
country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as CountryCode,change: null == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as RankingChange,
  ));
}
/// Create a copy of ChangeRankingParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RankingChangeCopyWith<$Res> get change {
  
  return $RankingChangeCopyWith<$Res>(_self.change, (value) {
    return _then(_self.copyWith(change: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChangeRankingParams].
extension ChangeRankingParamsPatterns on ChangeRankingParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChangeRankingParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChangeRankingParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChangeRankingParams value)  $default,){
final _that = this;
switch (_that) {
case _ChangeRankingParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChangeRankingParams value)?  $default,){
final _that = this;
switch (_that) {
case _ChangeRankingParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CountryCode country,  RankingChange change)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChangeRankingParams() when $default != null:
return $default(_that.country,_that.change);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CountryCode country,  RankingChange change)  $default,) {final _that = this;
switch (_that) {
case _ChangeRankingParams():
return $default(_that.country,_that.change);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CountryCode country,  RankingChange change)?  $default,) {final _that = this;
switch (_that) {
case _ChangeRankingParams() when $default != null:
return $default(_that.country,_that.change);case _:
  return null;

}
}

}

/// @nodoc


class _ChangeRankingParams implements ChangeRankingParams {
  const _ChangeRankingParams({required this.country, required this.change});
  

@override final  CountryCode country;
@override final  RankingChange change;

/// Create a copy of ChangeRankingParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangeRankingParamsCopyWith<_ChangeRankingParams> get copyWith => __$ChangeRankingParamsCopyWithImpl<_ChangeRankingParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangeRankingParams&&(identical(other.country, country) || other.country == country)&&(identical(other.change, change) || other.change == change));
}


@override
int get hashCode {
    return Object.hash(runtimeType,country,change);
}

@override
String toString() {
    return 'ChangeRankingParams(country: $country, change: $change)';
}


}

/// @nodoc
abstract mixin class _$ChangeRankingParamsCopyWith<$Res> implements $ChangeRankingParamsCopyWith<$Res> {
  factory _$ChangeRankingParamsCopyWith(_ChangeRankingParams value, $Res Function(_ChangeRankingParams) _then) = __$ChangeRankingParamsCopyWithImpl;
@override @useResult
$Res call({
 CountryCode country, RankingChange change
});


@override $RankingChangeCopyWith<$Res> get change;

}
/// @nodoc
class __$ChangeRankingParamsCopyWithImpl<$Res>
    implements _$ChangeRankingParamsCopyWith<$Res> {
  __$ChangeRankingParamsCopyWithImpl(this._self, this._then);

  final _ChangeRankingParams _self;
  final $Res Function(_ChangeRankingParams) _then;

/// Create a copy of ChangeRankingParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? country = null,Object? change = null,}) {
  return _then(_ChangeRankingParams(
country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as CountryCode,change: null == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as RankingChange,
  ));
}

/// Create a copy of ChangeRankingParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RankingChangeCopyWith<$Res> get change {
  
  return $RankingChangeCopyWith<$Res>(_self.change, (value) {
    return _then(_self.copyWith(change: value));
  });
}
}

// dart format on
