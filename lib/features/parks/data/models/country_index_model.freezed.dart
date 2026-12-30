// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'country_index_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CountryIndexModel {

 int get schemaVersion; List<CountryEntryModel> get countries;
/// Create a copy of CountryIndexModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountryIndexModelCopyWith<CountryIndexModel> get copyWith => _$CountryIndexModelCopyWithImpl<CountryIndexModel>(this as CountryIndexModel, _$identity);

  /// Serializes this CountryIndexModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CountryIndexModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CountryIndexModel&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&const DeepCollectionEquality().equals(other.countries, _this.countries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CountryIndexModel;
  return Object.hash(runtimeType,_this.schemaVersion,const DeepCollectionEquality().hash(_this.countries));
}

@override
String toString() {
  final _this = this as CountryIndexModel;
  return 'CountryIndexModel(schemaVersion: ${_this.schemaVersion}, countries: ${_this.countries})';
}


}

/// @nodoc
abstract mixin class $CountryIndexModelCopyWith<$Res>  {
  factory $CountryIndexModelCopyWith(CountryIndexModel value, $Res Function(CountryIndexModel) _then) = _$CountryIndexModelCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, List<CountryEntryModel> countries
});




}
/// @nodoc
class _$CountryIndexModelCopyWithImpl<$Res>
    implements $CountryIndexModelCopyWith<$Res> {
  _$CountryIndexModelCopyWithImpl(this._self, this._then);

  final CountryIndexModel _self;
  final $Res Function(CountryIndexModel) _then;

/// Create a copy of CountryIndexModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? countries = null,}) {
  return _then(CountryIndexModel(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,countries: null == countries ? _self.countries : countries // ignore: cast_nullable_to_non_nullable
as List<CountryEntryModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [CountryIndexModel].
extension CountryIndexModelPatterns on CountryIndexModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CountryIndexModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CountryIndexModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CountryIndexModel value)  $default,){
final _that = this;
switch (_that) {
case _CountryIndexModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CountryIndexModel value)?  $default,){
final _that = this;
switch (_that) {
case _CountryIndexModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  List<CountryEntryModel> countries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CountryIndexModel() when $default != null:
return $default(_that.schemaVersion,_that.countries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  List<CountryEntryModel> countries)  $default,) {final _that = this;
switch (_that) {
case _CountryIndexModel():
return $default(_that.schemaVersion,_that.countries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  List<CountryEntryModel> countries)?  $default,) {final _that = this;
switch (_that) {
case _CountryIndexModel() when $default != null:
return $default(_that.schemaVersion,_that.countries);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _CountryIndexModel extends CountryIndexModel {
  const _CountryIndexModel({required this.schemaVersion, required  List<CountryEntryModel> countries}): _countries = countries,super._();
  factory _CountryIndexModel.fromJson(Map<String, dynamic> json) => _$CountryIndexModelFromJson(json);

@override final  int schemaVersion;
 final  List<CountryEntryModel> _countries;
@override List<CountryEntryModel> get countries {
  if (_countries is EqualUnmodifiableListView) return _countries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_countries);
}


/// Create a copy of CountryIndexModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CountryIndexModelCopyWith<_CountryIndexModel> get copyWith => __$CountryIndexModelCopyWithImpl<_CountryIndexModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CountryIndexModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CountryIndexModel&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&const DeepCollectionEquality().equals(other.countries, _countries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schemaVersion,const DeepCollectionEquality().hash(_countries));
}

@override
String toString() {
    return 'CountryIndexModel(schemaVersion: $schemaVersion, countries: $countries)';
}


}

/// @nodoc
abstract mixin class _$CountryIndexModelCopyWith<$Res> implements $CountryIndexModelCopyWith<$Res> {
  factory _$CountryIndexModelCopyWith(_CountryIndexModel value, $Res Function(_CountryIndexModel) _then) = __$CountryIndexModelCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, List<CountryEntryModel> countries
});




}
/// @nodoc
class __$CountryIndexModelCopyWithImpl<$Res>
    implements _$CountryIndexModelCopyWith<$Res> {
  __$CountryIndexModelCopyWithImpl(this._self, this._then);

  final _CountryIndexModel _self;
  final $Res Function(_CountryIndexModel) _then;

/// Create a copy of CountryIndexModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? countries = null,}) {
  return _then(_CountryIndexModel(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,countries: null == countries ? _self._countries : countries // ignore: cast_nullable_to_non_nullable
as List<CountryEntryModel>,
  ));
}


}


/// @nodoc
mixin _$CountryEntryModel {

 String get code; String get name;
/// Create a copy of CountryEntryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountryEntryModelCopyWith<CountryEntryModel> get copyWith => _$CountryEntryModelCopyWithImpl<CountryEntryModel>(this as CountryEntryModel, _$identity);

  /// Serializes this CountryEntryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CountryEntryModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CountryEntryModel&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CountryEntryModel;
  return Object.hash(runtimeType,_this.code,_this.name);
}

@override
String toString() {
  final _this = this as CountryEntryModel;
  return 'CountryEntryModel(code: ${_this.code}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $CountryEntryModelCopyWith<$Res>  {
  factory $CountryEntryModelCopyWith(CountryEntryModel value, $Res Function(CountryEntryModel) _then) = _$CountryEntryModelCopyWithImpl;
@useResult
$Res call({
 String code, String name
});




}
/// @nodoc
class _$CountryEntryModelCopyWithImpl<$Res>
    implements $CountryEntryModelCopyWith<$Res> {
  _$CountryEntryModelCopyWithImpl(this._self, this._then);

  final CountryEntryModel _self;
  final $Res Function(CountryEntryModel) _then;

/// Create a copy of CountryEntryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? name = null,}) {
  return _then(CountryEntryModel(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CountryEntryModel].
extension CountryEntryModelPatterns on CountryEntryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CountryEntryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CountryEntryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CountryEntryModel value)  $default,){
final _that = this;
switch (_that) {
case _CountryEntryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CountryEntryModel value)?  $default,){
final _that = this;
switch (_that) {
case _CountryEntryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CountryEntryModel() when $default != null:
return $default(_that.code,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String name)  $default,) {final _that = this;
switch (_that) {
case _CountryEntryModel():
return $default(_that.code,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String name)?  $default,) {final _that = this;
switch (_that) {
case _CountryEntryModel() when $default != null:
return $default(_that.code,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CountryEntryModel extends CountryEntryModel {
  const _CountryEntryModel({required this.code, required this.name}): super._();
  factory _CountryEntryModel.fromJson(Map<String, dynamic> json) => _$CountryEntryModelFromJson(json);

@override final  String code;
@override final  String name;

/// Create a copy of CountryEntryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CountryEntryModelCopyWith<_CountryEntryModel> get copyWith => __$CountryEntryModelCopyWithImpl<_CountryEntryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CountryEntryModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CountryEntryModel&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,name);
}

@override
String toString() {
    return 'CountryEntryModel(code: $code, name: $name)';
}


}

/// @nodoc
abstract mixin class _$CountryEntryModelCopyWith<$Res> implements $CountryEntryModelCopyWith<$Res> {
  factory _$CountryEntryModelCopyWith(_CountryEntryModel value, $Res Function(_CountryEntryModel) _then) = __$CountryEntryModelCopyWithImpl;
@override @useResult
$Res call({
 String code, String name
});




}
/// @nodoc
class __$CountryEntryModelCopyWithImpl<$Res>
    implements _$CountryEntryModelCopyWith<$Res> {
  __$CountryEntryModelCopyWithImpl(this._self, this._then);

  final _CountryEntryModel _self;
  final $Res Function(_CountryEntryModel) _then;

/// Create a copy of CountryEntryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? name = null,}) {
  return _then(_CountryEntryModel(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
