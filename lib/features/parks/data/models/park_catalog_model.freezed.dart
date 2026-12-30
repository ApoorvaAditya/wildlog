// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_catalog_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ParkCatalogModel {

 int get schemaVersion; String get country; List<ParkModel> get parks;
/// Create a copy of ParkCatalogModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkCatalogModelCopyWith<ParkCatalogModel> get copyWith => _$ParkCatalogModelCopyWithImpl<ParkCatalogModel>(this as ParkCatalogModel, _$identity);

  /// Serializes this ParkCatalogModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParkCatalogModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkCatalogModel&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&(identical(other.country, _this.country) || other.country == _this.country)&&const DeepCollectionEquality().equals(other.parks, _this.parks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParkCatalogModel;
  return Object.hash(runtimeType,_this.schemaVersion,_this.country,const DeepCollectionEquality().hash(_this.parks));
}

@override
String toString() {
  final _this = this as ParkCatalogModel;
  return 'ParkCatalogModel(schemaVersion: ${_this.schemaVersion}, country: ${_this.country}, parks: ${_this.parks})';
}


}

/// @nodoc
abstract mixin class $ParkCatalogModelCopyWith<$Res>  {
  factory $ParkCatalogModelCopyWith(ParkCatalogModel value, $Res Function(ParkCatalogModel) _then) = _$ParkCatalogModelCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, String country, List<ParkModel> parks
});




}
/// @nodoc
class _$ParkCatalogModelCopyWithImpl<$Res>
    implements $ParkCatalogModelCopyWith<$Res> {
  _$ParkCatalogModelCopyWithImpl(this._self, this._then);

  final ParkCatalogModel _self;
  final $Res Function(ParkCatalogModel) _then;

/// Create a copy of ParkCatalogModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? country = null,Object? parks = null,}) {
  return _then(ParkCatalogModel(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,parks: null == parks ? _self.parks : parks // ignore: cast_nullable_to_non_nullable
as List<ParkModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [ParkCatalogModel].
extension ParkCatalogModelPatterns on ParkCatalogModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkCatalogModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkCatalogModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkCatalogModel value)  $default,){
final _that = this;
switch (_that) {
case _ParkCatalogModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkCatalogModel value)?  $default,){
final _that = this;
switch (_that) {
case _ParkCatalogModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  String country,  List<ParkModel> parks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkCatalogModel() when $default != null:
return $default(_that.schemaVersion,_that.country,_that.parks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  String country,  List<ParkModel> parks)  $default,) {final _that = this;
switch (_that) {
case _ParkCatalogModel():
return $default(_that.schemaVersion,_that.country,_that.parks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  String country,  List<ParkModel> parks)?  $default,) {final _that = this;
switch (_that) {
case _ParkCatalogModel() when $default != null:
return $default(_that.schemaVersion,_that.country,_that.parks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParkCatalogModel extends ParkCatalogModel {
  const _ParkCatalogModel({required this.schemaVersion, required this.country, required  List<ParkModel> parks}): _parks = parks,super._();
  factory _ParkCatalogModel.fromJson(Map<String, dynamic> json) => _$ParkCatalogModelFromJson(json);

@override final  int schemaVersion;
@override final  String country;
 final  List<ParkModel> _parks;
@override List<ParkModel> get parks {
  if (_parks is EqualUnmodifiableListView) return _parks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parks);
}


/// Create a copy of ParkCatalogModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkCatalogModelCopyWith<_ParkCatalogModel> get copyWith => __$ParkCatalogModelCopyWithImpl<_ParkCatalogModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParkCatalogModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkCatalogModel&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.country, country) || other.country == country)&&const DeepCollectionEquality().equals(other.parks, _parks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schemaVersion,country,const DeepCollectionEquality().hash(_parks));
}

@override
String toString() {
    return 'ParkCatalogModel(schemaVersion: $schemaVersion, country: $country, parks: $parks)';
}


}

/// @nodoc
abstract mixin class _$ParkCatalogModelCopyWith<$Res> implements $ParkCatalogModelCopyWith<$Res> {
  factory _$ParkCatalogModelCopyWith(_ParkCatalogModel value, $Res Function(_ParkCatalogModel) _then) = __$ParkCatalogModelCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, String country, List<ParkModel> parks
});




}
/// @nodoc
class __$ParkCatalogModelCopyWithImpl<$Res>
    implements _$ParkCatalogModelCopyWith<$Res> {
  __$ParkCatalogModelCopyWithImpl(this._self, this._then);

  final _ParkCatalogModel _self;
  final $Res Function(_ParkCatalogModel) _then;

/// Create a copy of ParkCatalogModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? country = null,Object? parks = null,}) {
  return _then(_ParkCatalogModel(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,parks: null == parks ? _self._parks : parks // ignore: cast_nullable_to_non_nullable
as List<ParkModel>,
  ));
}


}

// dart format on
