// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_rankings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ParkRankings {

 Map<CountryCode, ParkRanking> get byCountry;
/// Create a copy of ParkRankings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkRankingsCopyWith<ParkRankings> get copyWith => _$ParkRankingsCopyWithImpl<ParkRankings>(this as ParkRankings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ParkRankings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkRankings&&const DeepCollectionEquality().equals(other.byCountry, _this.byCountry));
}


@override
int get hashCode {
  final _this = this as ParkRankings;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.byCountry));
}

@override
String toString() {
  final _this = this as ParkRankings;
  return 'ParkRankings(byCountry: ${_this.byCountry})';
}


}

/// @nodoc
abstract mixin class $ParkRankingsCopyWith<$Res>  {
  factory $ParkRankingsCopyWith(ParkRankings value, $Res Function(ParkRankings) _then) = _$ParkRankingsCopyWithImpl;
@useResult
$Res call({
 Map<CountryCode, ParkRanking> byCountry
});




}
/// @nodoc
class _$ParkRankingsCopyWithImpl<$Res>
    implements $ParkRankingsCopyWith<$Res> {
  _$ParkRankingsCopyWithImpl(this._self, this._then);

  final ParkRankings _self;
  final $Res Function(ParkRankings) _then;

/// Create a copy of ParkRankings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? byCountry = null,}) {
  return _then(ParkRankings(
byCountry: null == byCountry ? _self.byCountry : byCountry // ignore: cast_nullable_to_non_nullable
as Map<CountryCode, ParkRanking>,
  ));
}

}


/// Adds pattern-matching-related methods to [ParkRankings].
extension ParkRankingsPatterns on ParkRankings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkRankings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkRankings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkRankings value)  $default,){
final _that = this;
switch (_that) {
case _ParkRankings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkRankings value)?  $default,){
final _that = this;
switch (_that) {
case _ParkRankings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<CountryCode, ParkRanking> byCountry)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkRankings() when $default != null:
return $default(_that.byCountry);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<CountryCode, ParkRanking> byCountry)  $default,) {final _that = this;
switch (_that) {
case _ParkRankings():
return $default(_that.byCountry);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<CountryCode, ParkRanking> byCountry)?  $default,) {final _that = this;
switch (_that) {
case _ParkRankings() when $default != null:
return $default(_that.byCountry);case _:
  return null;

}
}

}

/// @nodoc


class _ParkRankings extends ParkRankings {
  const _ParkRankings({required  Map<CountryCode, ParkRanking> byCountry}): _byCountry = byCountry,super._();
  

 final  Map<CountryCode, ParkRanking> _byCountry;
@override Map<CountryCode, ParkRanking> get byCountry {
  if (_byCountry is EqualUnmodifiableMapView) return _byCountry;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_byCountry);
}


/// Create a copy of ParkRankings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkRankingsCopyWith<_ParkRankings> get copyWith => __$ParkRankingsCopyWithImpl<_ParkRankings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkRankings&&const DeepCollectionEquality().equals(other.byCountry, _byCountry));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_byCountry));
}

@override
String toString() {
    return 'ParkRankings(byCountry: $byCountry)';
}


}

/// @nodoc
abstract mixin class _$ParkRankingsCopyWith<$Res> implements $ParkRankingsCopyWith<$Res> {
  factory _$ParkRankingsCopyWith(_ParkRankings value, $Res Function(_ParkRankings) _then) = __$ParkRankingsCopyWithImpl;
@override @useResult
$Res call({
 Map<CountryCode, ParkRanking> byCountry
});




}
/// @nodoc
class __$ParkRankingsCopyWithImpl<$Res>
    implements _$ParkRankingsCopyWith<$Res> {
  __$ParkRankingsCopyWithImpl(this._self, this._then);

  final _ParkRankings _self;
  final $Res Function(_ParkRankings) _then;

/// Create a copy of ParkRankings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? byCountry = null,}) {
  return _then(_ParkRankings(
byCountry: null == byCountry ? _self._byCountry : byCountry // ignore: cast_nullable_to_non_nullable
as Map<CountryCode, ParkRanking>,
  ));
}


}

// dart format on
