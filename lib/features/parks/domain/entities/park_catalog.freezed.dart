// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_catalog.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ParkCatalog {

 Country get country; NonEmptyList<Park> get parks;
/// Create a copy of ParkCatalog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkCatalogCopyWith<ParkCatalog> get copyWith => _$ParkCatalogCopyWithImpl<ParkCatalog>(this as ParkCatalog, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ParkCatalog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkCatalog&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.parks, _this.parks) || other.parks == _this.parks));
}


@override
int get hashCode {
  final _this = this as ParkCatalog;
  return Object.hash(runtimeType,_this.country,_this.parks);
}

@override
String toString() {
  final _this = this as ParkCatalog;
  return 'ParkCatalog(country: ${_this.country}, parks: ${_this.parks})';
}


}

/// @nodoc
abstract mixin class $ParkCatalogCopyWith<$Res>  {
  factory $ParkCatalogCopyWith(ParkCatalog value, $Res Function(ParkCatalog) _then) = _$ParkCatalogCopyWithImpl;
@useResult
$Res call({
 Country country, NonEmptyList<Park> parks
});




}
/// @nodoc
class _$ParkCatalogCopyWithImpl<$Res>
    implements $ParkCatalogCopyWith<$Res> {
  _$ParkCatalogCopyWithImpl(this._self, this._then);

  final ParkCatalog _self;
  final $Res Function(ParkCatalog) _then;

/// Create a copy of ParkCatalog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? country = null,Object? parks = null,}) {
  return _then(ParkCatalog(
country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as Country,parks: null == parks ? _self.parks : parks // ignore: cast_nullable_to_non_nullable
as NonEmptyList<Park>,
  ));
}

}


/// Adds pattern-matching-related methods to [ParkCatalog].
extension ParkCatalogPatterns on ParkCatalog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkCatalog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkCatalog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkCatalog value)  $default,){
final _that = this;
switch (_that) {
case _ParkCatalog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkCatalog value)?  $default,){
final _that = this;
switch (_that) {
case _ParkCatalog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Country country,  NonEmptyList<Park> parks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkCatalog() when $default != null:
return $default(_that.country,_that.parks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Country country,  NonEmptyList<Park> parks)  $default,) {final _that = this;
switch (_that) {
case _ParkCatalog():
return $default(_that.country,_that.parks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Country country,  NonEmptyList<Park> parks)?  $default,) {final _that = this;
switch (_that) {
case _ParkCatalog() when $default != null:
return $default(_that.country,_that.parks);case _:
  return null;

}
}

}

/// @nodoc


class _ParkCatalog extends ParkCatalog {
  const _ParkCatalog({required this.country, required this.parks}): super._();
  

@override final  Country country;
@override final  NonEmptyList<Park> parks;

/// Create a copy of ParkCatalog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkCatalogCopyWith<_ParkCatalog> get copyWith => __$ParkCatalogCopyWithImpl<_ParkCatalog>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkCatalog&&(identical(other.country, country) || other.country == country)&&(identical(other.parks, parks) || other.parks == parks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,country,parks);
}

@override
String toString() {
    return 'ParkCatalog(country: $country, parks: $parks)';
}


}

/// @nodoc
abstract mixin class _$ParkCatalogCopyWith<$Res> implements $ParkCatalogCopyWith<$Res> {
  factory _$ParkCatalogCopyWith(_ParkCatalog value, $Res Function(_ParkCatalog) _then) = __$ParkCatalogCopyWithImpl;
@override @useResult
$Res call({
 Country country, NonEmptyList<Park> parks
});




}
/// @nodoc
class __$ParkCatalogCopyWithImpl<$Res>
    implements _$ParkCatalogCopyWith<$Res> {
  __$ParkCatalogCopyWithImpl(this._self, this._then);

  final _ParkCatalog _self;
  final $Res Function(_ParkCatalog) _then;

/// Create a copy of ParkCatalog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? country = null,Object? parks = null,}) {
  return _then(_ParkCatalog(
country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as Country,parks: null == parks ? _self.parks : parks // ignore: cast_nullable_to_non_nullable
as NonEmptyList<Park>,
  ));
}


}

// dart format on
