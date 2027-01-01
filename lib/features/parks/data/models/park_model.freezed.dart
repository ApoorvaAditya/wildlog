// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ParkModel {

 String get id; String get name; List<String> get regions; Map<String, String> get sources; GeoPointModel get location; int get established; List<int> get bestMonths; String get designation; String? get description; ParkPhotoModel? get photo;
/// Create a copy of ParkModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkModelCopyWith<ParkModel> get copyWith => _$ParkModelCopyWithImpl<ParkModel>(this as ParkModel, _$identity);

  /// Serializes this ParkModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParkModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.regions, _this.regions)&&const DeepCollectionEquality().equals(other.sources, _this.sources)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.established, _this.established) || other.established == _this.established)&&const DeepCollectionEquality().equals(other.bestMonths, _this.bestMonths)&&(identical(other.designation, _this.designation) || other.designation == _this.designation)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.photo, _this.photo) || other.photo == _this.photo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParkModel;
  return Object.hash(runtimeType,_this.id,_this.name,const DeepCollectionEquality().hash(_this.regions),const DeepCollectionEquality().hash(_this.sources),_this.location,_this.established,const DeepCollectionEquality().hash(_this.bestMonths),_this.designation,_this.description,_this.photo);
}

@override
String toString() {
  final _this = this as ParkModel;
  return 'ParkModel(id: ${_this.id}, name: ${_this.name}, regions: ${_this.regions}, sources: ${_this.sources}, location: ${_this.location}, established: ${_this.established}, bestMonths: ${_this.bestMonths}, designation: ${_this.designation}, description: ${_this.description}, photo: ${_this.photo})';
}


}

/// @nodoc
abstract mixin class $ParkModelCopyWith<$Res>  {
  factory $ParkModelCopyWith(ParkModel value, $Res Function(ParkModel) _then) = _$ParkModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, List<String> regions, Map<String, String> sources, GeoPointModel location, int established, List<int> bestMonths, String designation, String? description, ParkPhotoModel? photo
});


$GeoPointModelCopyWith<$Res> get location;$ParkPhotoModelCopyWith<$Res>? get photo;

}
/// @nodoc
class _$ParkModelCopyWithImpl<$Res>
    implements $ParkModelCopyWith<$Res> {
  _$ParkModelCopyWithImpl(this._self, this._then);

  final ParkModel _self;
  final $Res Function(ParkModel) _then;

/// Create a copy of ParkModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? regions = null,Object? sources = null,Object? location = null,Object? established = null,Object? bestMonths = null,Object? designation = null,Object? description = freezed,Object? photo = freezed,}) {
  return _then(ParkModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,regions: null == regions ? _self.regions : regions // ignore: cast_nullable_to_non_nullable
as List<String>,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as Map<String, String>,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as GeoPointModel,established: null == established ? _self.established : established // ignore: cast_nullable_to_non_nullable
as int,bestMonths: null == bestMonths ? _self.bestMonths : bestMonths // ignore: cast_nullable_to_non_nullable
as List<int>,designation: null == designation ? _self.designation : designation // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as ParkPhotoModel?,
  ));
}
/// Create a copy of ParkModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeoPointModelCopyWith<$Res> get location {
  
  return $GeoPointModelCopyWith<$Res>(_self.location, (value) {
    return _then(_self.copyWith(location: value));
  });
}/// Create a copy of ParkModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParkPhotoModelCopyWith<$Res>? get photo {
    if (_self.photo == null) {
    return null;
  }

  return $ParkPhotoModelCopyWith<$Res>(_self.photo!, (value) {
    return _then(_self.copyWith(photo: value));
  });
}
}


/// Adds pattern-matching-related methods to [ParkModel].
extension ParkModelPatterns on ParkModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkModel value)  $default,){
final _that = this;
switch (_that) {
case _ParkModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkModel value)?  $default,){
final _that = this;
switch (_that) {
case _ParkModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  List<String> regions,  Map<String, String> sources,  GeoPointModel location,  int established,  List<int> bestMonths,  String designation,  String? description,  ParkPhotoModel? photo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkModel() when $default != null:
return $default(_that.id,_that.name,_that.regions,_that.sources,_that.location,_that.established,_that.bestMonths,_that.designation,_that.description,_that.photo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  List<String> regions,  Map<String, String> sources,  GeoPointModel location,  int established,  List<int> bestMonths,  String designation,  String? description,  ParkPhotoModel? photo)  $default,) {final _that = this;
switch (_that) {
case _ParkModel():
return $default(_that.id,_that.name,_that.regions,_that.sources,_that.location,_that.established,_that.bestMonths,_that.designation,_that.description,_that.photo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  List<String> regions,  Map<String, String> sources,  GeoPointModel location,  int established,  List<int> bestMonths,  String designation,  String? description,  ParkPhotoModel? photo)?  $default,) {final _that = this;
switch (_that) {
case _ParkModel() when $default != null:
return $default(_that.id,_that.name,_that.regions,_that.sources,_that.location,_that.established,_that.bestMonths,_that.designation,_that.description,_that.photo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParkModel extends ParkModel {
  const _ParkModel({required this.id, required this.name, required  List<String> regions, required  Map<String, String> sources, required this.location, required this.established, required  List<int> bestMonths, this.designation = 'nationalPark', this.description, this.photo}): _regions = regions,_sources = sources,_bestMonths = bestMonths,super._();
  factory _ParkModel.fromJson(Map<String, dynamic> json) => _$ParkModelFromJson(json);

@override final  String id;
@override final  String name;
 final  List<String> _regions;
@override List<String> get regions {
  if (_regions is EqualUnmodifiableListView) return _regions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_regions);
}

 final  Map<String, String> _sources;
@override Map<String, String> get sources {
  if (_sources is EqualUnmodifiableMapView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_sources);
}

@override final  GeoPointModel location;
@override final  int established;
 final  List<int> _bestMonths;
@override List<int> get bestMonths {
  if (_bestMonths is EqualUnmodifiableListView) return _bestMonths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bestMonths);
}

@override@JsonKey() final  String designation;
@override final  String? description;
@override final  ParkPhotoModel? photo;

/// Create a copy of ParkModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkModelCopyWith<_ParkModel> get copyWith => __$ParkModelCopyWithImpl<_ParkModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParkModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.regions, _regions)&&const DeepCollectionEquality().equals(other.sources, _sources)&&(identical(other.location, location) || other.location == location)&&(identical(other.established, established) || other.established == established)&&const DeepCollectionEquality().equals(other.bestMonths, _bestMonths)&&(identical(other.designation, designation) || other.designation == designation)&&(identical(other.description, description) || other.description == description)&&(identical(other.photo, photo) || other.photo == photo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_regions),const DeepCollectionEquality().hash(_sources),location,established,const DeepCollectionEquality().hash(_bestMonths),designation,description,photo);
}

@override
String toString() {
    return 'ParkModel(id: $id, name: $name, regions: $regions, sources: $sources, location: $location, established: $established, bestMonths: $bestMonths, designation: $designation, description: $description, photo: $photo)';
}


}

/// @nodoc
abstract mixin class _$ParkModelCopyWith<$Res> implements $ParkModelCopyWith<$Res> {
  factory _$ParkModelCopyWith(_ParkModel value, $Res Function(_ParkModel) _then) = __$ParkModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, List<String> regions, Map<String, String> sources, GeoPointModel location, int established, List<int> bestMonths, String designation, String? description, ParkPhotoModel? photo
});


@override $GeoPointModelCopyWith<$Res> get location;@override $ParkPhotoModelCopyWith<$Res>? get photo;

}
/// @nodoc
class __$ParkModelCopyWithImpl<$Res>
    implements _$ParkModelCopyWith<$Res> {
  __$ParkModelCopyWithImpl(this._self, this._then);

  final _ParkModel _self;
  final $Res Function(_ParkModel) _then;

/// Create a copy of ParkModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? regions = null,Object? sources = null,Object? location = null,Object? established = null,Object? bestMonths = null,Object? designation = null,Object? description = freezed,Object? photo = freezed,}) {
  return _then(_ParkModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,regions: null == regions ? _self._regions : regions // ignore: cast_nullable_to_non_nullable
as List<String>,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as Map<String, String>,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as GeoPointModel,established: null == established ? _self.established : established // ignore: cast_nullable_to_non_nullable
as int,bestMonths: null == bestMonths ? _self._bestMonths : bestMonths // ignore: cast_nullable_to_non_nullable
as List<int>,designation: null == designation ? _self.designation : designation // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as ParkPhotoModel?,
  ));
}

/// Create a copy of ParkModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeoPointModelCopyWith<$Res> get location {
  
  return $GeoPointModelCopyWith<$Res>(_self.location, (value) {
    return _then(_self.copyWith(location: value));
  });
}/// Create a copy of ParkModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParkPhotoModelCopyWith<$Res>? get photo {
    if (_self.photo == null) {
    return null;
  }

  return $ParkPhotoModelCopyWith<$Res>(_self.photo!, (value) {
    return _then(_self.copyWith(photo: value));
  });
}
}


/// @nodoc
mixin _$ParkPhotoModel {

 String get credit; String get alt; bool get darkTop;
/// Create a copy of ParkPhotoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkPhotoModelCopyWith<ParkPhotoModel> get copyWith => _$ParkPhotoModelCopyWithImpl<ParkPhotoModel>(this as ParkPhotoModel, _$identity);

  /// Serializes this ParkPhotoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParkPhotoModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkPhotoModel&&(identical(other.credit, _this.credit) || other.credit == _this.credit)&&(identical(other.alt, _this.alt) || other.alt == _this.alt)&&(identical(other.darkTop, _this.darkTop) || other.darkTop == _this.darkTop));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParkPhotoModel;
  return Object.hash(runtimeType,_this.credit,_this.alt,_this.darkTop);
}

@override
String toString() {
  final _this = this as ParkPhotoModel;
  return 'ParkPhotoModel(credit: ${_this.credit}, alt: ${_this.alt}, darkTop: ${_this.darkTop})';
}


}

/// @nodoc
abstract mixin class $ParkPhotoModelCopyWith<$Res>  {
  factory $ParkPhotoModelCopyWith(ParkPhotoModel value, $Res Function(ParkPhotoModel) _then) = _$ParkPhotoModelCopyWithImpl;
@useResult
$Res call({
 String credit, String alt, bool darkTop
});




}
/// @nodoc
class _$ParkPhotoModelCopyWithImpl<$Res>
    implements $ParkPhotoModelCopyWith<$Res> {
  _$ParkPhotoModelCopyWithImpl(this._self, this._then);

  final ParkPhotoModel _self;
  final $Res Function(ParkPhotoModel) _then;

/// Create a copy of ParkPhotoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? credit = null,Object? alt = null,Object? darkTop = null,}) {
  return _then(ParkPhotoModel(
credit: null == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as String,alt: null == alt ? _self.alt : alt // ignore: cast_nullable_to_non_nullable
as String,darkTop: null == darkTop ? _self.darkTop : darkTop // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ParkPhotoModel].
extension ParkPhotoModelPatterns on ParkPhotoModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkPhotoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkPhotoModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkPhotoModel value)  $default,){
final _that = this;
switch (_that) {
case _ParkPhotoModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkPhotoModel value)?  $default,){
final _that = this;
switch (_that) {
case _ParkPhotoModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String credit,  String alt,  bool darkTop)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkPhotoModel() when $default != null:
return $default(_that.credit,_that.alt,_that.darkTop);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String credit,  String alt,  bool darkTop)  $default,) {final _that = this;
switch (_that) {
case _ParkPhotoModel():
return $default(_that.credit,_that.alt,_that.darkTop);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String credit,  String alt,  bool darkTop)?  $default,) {final _that = this;
switch (_that) {
case _ParkPhotoModel() when $default != null:
return $default(_that.credit,_that.alt,_that.darkTop);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParkPhotoModel extends ParkPhotoModel {
  const _ParkPhotoModel({required this.credit, required this.alt, this.darkTop = false}): super._();
  factory _ParkPhotoModel.fromJson(Map<String, dynamic> json) => _$ParkPhotoModelFromJson(json);

@override final  String credit;
@override final  String alt;
@override@JsonKey() final  bool darkTop;

/// Create a copy of ParkPhotoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkPhotoModelCopyWith<_ParkPhotoModel> get copyWith => __$ParkPhotoModelCopyWithImpl<_ParkPhotoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParkPhotoModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkPhotoModel&&(identical(other.credit, credit) || other.credit == credit)&&(identical(other.alt, alt) || other.alt == alt)&&(identical(other.darkTop, darkTop) || other.darkTop == darkTop));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,credit,alt,darkTop);
}

@override
String toString() {
    return 'ParkPhotoModel(credit: $credit, alt: $alt, darkTop: $darkTop)';
}


}

/// @nodoc
abstract mixin class _$ParkPhotoModelCopyWith<$Res> implements $ParkPhotoModelCopyWith<$Res> {
  factory _$ParkPhotoModelCopyWith(_ParkPhotoModel value, $Res Function(_ParkPhotoModel) _then) = __$ParkPhotoModelCopyWithImpl;
@override @useResult
$Res call({
 String credit, String alt, bool darkTop
});




}
/// @nodoc
class __$ParkPhotoModelCopyWithImpl<$Res>
    implements _$ParkPhotoModelCopyWith<$Res> {
  __$ParkPhotoModelCopyWithImpl(this._self, this._then);

  final _ParkPhotoModel _self;
  final $Res Function(_ParkPhotoModel) _then;

/// Create a copy of ParkPhotoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? credit = null,Object? alt = null,Object? darkTop = null,}) {
  return _then(_ParkPhotoModel(
credit: null == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as String,alt: null == alt ? _self.alt : alt // ignore: cast_nullable_to_non_nullable
as String,darkTop: null == darkTop ? _self.darkTop : darkTop // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$GeoPointModel {

 double get lat; double get lng;
/// Create a copy of GeoPointModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GeoPointModelCopyWith<GeoPointModel> get copyWith => _$GeoPointModelCopyWithImpl<GeoPointModel>(this as GeoPointModel, _$identity);

  /// Serializes this GeoPointModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GeoPointModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GeoPointModel&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GeoPointModel;
  return Object.hash(runtimeType,_this.lat,_this.lng);
}

@override
String toString() {
  final _this = this as GeoPointModel;
  return 'GeoPointModel(lat: ${_this.lat}, lng: ${_this.lng})';
}


}

/// @nodoc
abstract mixin class $GeoPointModelCopyWith<$Res>  {
  factory $GeoPointModelCopyWith(GeoPointModel value, $Res Function(GeoPointModel) _then) = _$GeoPointModelCopyWithImpl;
@useResult
$Res call({
 double lat, double lng
});




}
/// @nodoc
class _$GeoPointModelCopyWithImpl<$Res>
    implements $GeoPointModelCopyWith<$Res> {
  _$GeoPointModelCopyWithImpl(this._self, this._then);

  final GeoPointModel _self;
  final $Res Function(GeoPointModel) _then;

/// Create a copy of GeoPointModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lat = null,Object? lng = null,}) {
  return _then(GeoPointModel(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [GeoPointModel].
extension GeoPointModelPatterns on GeoPointModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GeoPointModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GeoPointModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GeoPointModel value)  $default,){
final _that = this;
switch (_that) {
case _GeoPointModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GeoPointModel value)?  $default,){
final _that = this;
switch (_that) {
case _GeoPointModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double lat,  double lng)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GeoPointModel() when $default != null:
return $default(_that.lat,_that.lng);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double lat,  double lng)  $default,) {final _that = this;
switch (_that) {
case _GeoPointModel():
return $default(_that.lat,_that.lng);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double lat,  double lng)?  $default,) {final _that = this;
switch (_that) {
case _GeoPointModel() when $default != null:
return $default(_that.lat,_that.lng);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GeoPointModel extends GeoPointModel {
  const _GeoPointModel({required this.lat, required this.lng}): super._();
  factory _GeoPointModel.fromJson(Map<String, dynamic> json) => _$GeoPointModelFromJson(json);

@override final  double lat;
@override final  double lng;

/// Create a copy of GeoPointModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GeoPointModelCopyWith<_GeoPointModel> get copyWith => __$GeoPointModelCopyWithImpl<_GeoPointModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GeoPointModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GeoPointModel&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,lat,lng);
}

@override
String toString() {
    return 'GeoPointModel(lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class _$GeoPointModelCopyWith<$Res> implements $GeoPointModelCopyWith<$Res> {
  factory _$GeoPointModelCopyWith(_GeoPointModel value, $Res Function(_GeoPointModel) _then) = __$GeoPointModelCopyWithImpl;
@override @useResult
$Res call({
 double lat, double lng
});




}
/// @nodoc
class __$GeoPointModelCopyWithImpl<$Res>
    implements _$GeoPointModelCopyWith<$Res> {
  __$GeoPointModelCopyWithImpl(this._self, this._then);

  final _GeoPointModel _self;
  final $Res Function(_GeoPointModel) _then;

/// Create a copy of GeoPointModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lat = null,Object? lng = null,}) {
  return _then(_GeoPointModel(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
