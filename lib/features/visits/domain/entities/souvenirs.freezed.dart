// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'souvenirs.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Souvenirs {

 bool get passportStamp; bool get magnet;
/// Create a copy of Souvenirs
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SouvenirsCopyWith<Souvenirs> get copyWith => _$SouvenirsCopyWithImpl<Souvenirs>(this as Souvenirs, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Souvenirs;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Souvenirs&&(identical(other.passportStamp, _this.passportStamp) || other.passportStamp == _this.passportStamp)&&(identical(other.magnet, _this.magnet) || other.magnet == _this.magnet));
}


@override
int get hashCode {
  final _this = this as Souvenirs;
  return Object.hash(runtimeType,_this.passportStamp,_this.magnet);
}

@override
String toString() {
  final _this = this as Souvenirs;
  return 'Souvenirs(passportStamp: ${_this.passportStamp}, magnet: ${_this.magnet})';
}


}

/// @nodoc
abstract mixin class $SouvenirsCopyWith<$Res>  {
  factory $SouvenirsCopyWith(Souvenirs value, $Res Function(Souvenirs) _then) = _$SouvenirsCopyWithImpl;
@useResult
$Res call({
 bool passportStamp, bool magnet
});




}
/// @nodoc
class _$SouvenirsCopyWithImpl<$Res>
    implements $SouvenirsCopyWith<$Res> {
  _$SouvenirsCopyWithImpl(this._self, this._then);

  final Souvenirs _self;
  final $Res Function(Souvenirs) _then;

/// Create a copy of Souvenirs
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? passportStamp = null,Object? magnet = null,}) {
  return _then(Souvenirs(
passportStamp: null == passportStamp ? _self.passportStamp : passportStamp // ignore: cast_nullable_to_non_nullable
as bool,magnet: null == magnet ? _self.magnet : magnet // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Souvenirs].
extension SouvenirsPatterns on Souvenirs {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Souvenirs value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Souvenirs() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Souvenirs value)  $default,){
final _that = this;
switch (_that) {
case _Souvenirs():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Souvenirs value)?  $default,){
final _that = this;
switch (_that) {
case _Souvenirs() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool passportStamp,  bool magnet)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Souvenirs() when $default != null:
return $default(_that.passportStamp,_that.magnet);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool passportStamp,  bool magnet)  $default,) {final _that = this;
switch (_that) {
case _Souvenirs():
return $default(_that.passportStamp,_that.magnet);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool passportStamp,  bool magnet)?  $default,) {final _that = this;
switch (_that) {
case _Souvenirs() when $default != null:
return $default(_that.passportStamp,_that.magnet);case _:
  return null;

}
}

}

/// @nodoc


class _Souvenirs implements Souvenirs {
  const _Souvenirs({required this.passportStamp, required this.magnet});
  

@override final  bool passportStamp;
@override final  bool magnet;

/// Create a copy of Souvenirs
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SouvenirsCopyWith<_Souvenirs> get copyWith => __$SouvenirsCopyWithImpl<_Souvenirs>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Souvenirs&&(identical(other.passportStamp, passportStamp) || other.passportStamp == passportStamp)&&(identical(other.magnet, magnet) || other.magnet == magnet));
}


@override
int get hashCode {
    return Object.hash(runtimeType,passportStamp,magnet);
}

@override
String toString() {
    return 'Souvenirs(passportStamp: $passportStamp, magnet: $magnet)';
}


}

/// @nodoc
abstract mixin class _$SouvenirsCopyWith<$Res> implements $SouvenirsCopyWith<$Res> {
  factory _$SouvenirsCopyWith(_Souvenirs value, $Res Function(_Souvenirs) _then) = __$SouvenirsCopyWithImpl;
@override @useResult
$Res call({
 bool passportStamp, bool magnet
});




}
/// @nodoc
class __$SouvenirsCopyWithImpl<$Res>
    implements _$SouvenirsCopyWith<$Res> {
  __$SouvenirsCopyWithImpl(this._self, this._then);

  final _Souvenirs _self;
  final $Res Function(_Souvenirs) _then;

/// Create a copy of Souvenirs
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? passportStamp = null,Object? magnet = null,}) {
  return _then(_Souvenirs(
passportStamp: null == passportStamp ? _self.passportStamp : passportStamp // ignore: cast_nullable_to_non_nullable
as bool,magnet: null == magnet ? _self.magnet : magnet // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
