// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Park {

 ParkId get id; ParkName get name; Country get country; NonEmptyList<RegionCode> get regions; GeoPoint get location; List<SourceId> get sourceIds; EstablishedYear get established; Set<Month> get bestMonths; ParkDesignation get designation; Option<ParkDescription> get description; Option<ParkPhoto> get photo;
/// Create a copy of Park
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkCopyWith<Park> get copyWith => _$ParkCopyWithImpl<Park>(this as Park, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Park;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Park&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.regions, _this.regions) || other.regions == _this.regions)&&(identical(other.location, _this.location) || other.location == _this.location)&&const DeepCollectionEquality().equals(other.sourceIds, _this.sourceIds)&&(identical(other.established, _this.established) || other.established == _this.established)&&const DeepCollectionEquality().equals(other.bestMonths, _this.bestMonths)&&(identical(other.designation, _this.designation) || other.designation == _this.designation)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.photo, _this.photo) || other.photo == _this.photo));
}


@override
int get hashCode {
  final _this = this as Park;
  return Object.hash(runtimeType,_this.id,_this.name,_this.country,_this.regions,_this.location,const DeepCollectionEquality().hash(_this.sourceIds),_this.established,const DeepCollectionEquality().hash(_this.bestMonths),_this.designation,_this.description,_this.photo);
}

@override
String toString() {
  final _this = this as Park;
  return 'Park(id: ${_this.id}, name: ${_this.name}, country: ${_this.country}, regions: ${_this.regions}, location: ${_this.location}, sourceIds: ${_this.sourceIds}, established: ${_this.established}, bestMonths: ${_this.bestMonths}, designation: ${_this.designation}, description: ${_this.description}, photo: ${_this.photo})';
}


}

/// @nodoc
abstract mixin class $ParkCopyWith<$Res>  {
  factory $ParkCopyWith(Park value, $Res Function(Park) _then) = _$ParkCopyWithImpl;
@useResult
$Res call({
 ParkId id, ParkName name, Country country, NonEmptyList<RegionCode> regions, GeoPoint location, List<SourceId> sourceIds, EstablishedYear established, Set<Month> bestMonths, ParkDesignation designation, Option<ParkDescription> description, Option<ParkPhoto> photo
});




}
/// @nodoc
class _$ParkCopyWithImpl<$Res>
    implements $ParkCopyWith<$Res> {
  _$ParkCopyWithImpl(this._self, this._then);

  final Park _self;
  final $Res Function(Park) _then;

/// Create a copy of Park
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? country = null,Object? regions = null,Object? location = null,Object? sourceIds = null,Object? established = null,Object? bestMonths = null,Object? designation = null,Object? description = null,Object? photo = null,}) {
  return _then(Park(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ParkId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as ParkName,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as Country,regions: null == regions ? _self.regions : regions // ignore: cast_nullable_to_non_nullable
as NonEmptyList<RegionCode>,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as GeoPoint,sourceIds: null == sourceIds ? _self.sourceIds : sourceIds // ignore: cast_nullable_to_non_nullable
as List<SourceId>,established: null == established ? _self.established : established // ignore: cast_nullable_to_non_nullable
as EstablishedYear,bestMonths: null == bestMonths ? _self.bestMonths : bestMonths // ignore: cast_nullable_to_non_nullable
as Set<Month>,designation: null == designation ? _self.designation : designation // ignore: cast_nullable_to_non_nullable
as ParkDesignation,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as Option<ParkDescription>,photo: null == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as Option<ParkPhoto>,
  ));
}

}


/// Adds pattern-matching-related methods to [Park].
extension ParkPatterns on Park {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Park value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Park() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Park value)  $default,){
final _that = this;
switch (_that) {
case _Park():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Park value)?  $default,){
final _that = this;
switch (_that) {
case _Park() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ParkId id,  ParkName name,  Country country,  NonEmptyList<RegionCode> regions,  GeoPoint location,  List<SourceId> sourceIds,  EstablishedYear established,  Set<Month> bestMonths,  ParkDesignation designation,  Option<ParkDescription> description,  Option<ParkPhoto> photo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Park() when $default != null:
return $default(_that.id,_that.name,_that.country,_that.regions,_that.location,_that.sourceIds,_that.established,_that.bestMonths,_that.designation,_that.description,_that.photo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ParkId id,  ParkName name,  Country country,  NonEmptyList<RegionCode> regions,  GeoPoint location,  List<SourceId> sourceIds,  EstablishedYear established,  Set<Month> bestMonths,  ParkDesignation designation,  Option<ParkDescription> description,  Option<ParkPhoto> photo)  $default,) {final _that = this;
switch (_that) {
case _Park():
return $default(_that.id,_that.name,_that.country,_that.regions,_that.location,_that.sourceIds,_that.established,_that.bestMonths,_that.designation,_that.description,_that.photo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ParkId id,  ParkName name,  Country country,  NonEmptyList<RegionCode> regions,  GeoPoint location,  List<SourceId> sourceIds,  EstablishedYear established,  Set<Month> bestMonths,  ParkDesignation designation,  Option<ParkDescription> description,  Option<ParkPhoto> photo)?  $default,) {final _that = this;
switch (_that) {
case _Park() when $default != null:
return $default(_that.id,_that.name,_that.country,_that.regions,_that.location,_that.sourceIds,_that.established,_that.bestMonths,_that.designation,_that.description,_that.photo);case _:
  return null;

}
}

}

/// @nodoc


class _Park extends Park {
  const _Park({required this.id, required this.name, required this.country, required this.regions, required this.location, required  List<SourceId> sourceIds, required this.established, required  Set<Month> bestMonths, this.designation = ParkDesignation.nationalPark, this.description = const None(), this.photo = const None()}): _sourceIds = sourceIds,_bestMonths = bestMonths,super._();
  

@override final  ParkId id;
@override final  ParkName name;
@override final  Country country;
@override final  NonEmptyList<RegionCode> regions;
@override final  GeoPoint location;
 final  List<SourceId> _sourceIds;
@override List<SourceId> get sourceIds {
  if (_sourceIds is EqualUnmodifiableListView) return _sourceIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sourceIds);
}

@override final  EstablishedYear established;
 final  Set<Month> _bestMonths;
@override Set<Month> get bestMonths {
  if (_bestMonths is EqualUnmodifiableSetView) return _bestMonths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_bestMonths);
}

@override@JsonKey() final  ParkDesignation designation;
@override@JsonKey() final  Option<ParkDescription> description;
@override@JsonKey() final  Option<ParkPhoto> photo;

/// Create a copy of Park
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkCopyWith<_Park> get copyWith => __$ParkCopyWithImpl<_Park>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Park&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.country, country) || other.country == country)&&(identical(other.regions, regions) || other.regions == regions)&&(identical(other.location, location) || other.location == location)&&const DeepCollectionEquality().equals(other.sourceIds, _sourceIds)&&(identical(other.established, established) || other.established == established)&&const DeepCollectionEquality().equals(other.bestMonths, _bestMonths)&&(identical(other.designation, designation) || other.designation == designation)&&(identical(other.description, description) || other.description == description)&&(identical(other.photo, photo) || other.photo == photo));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,country,regions,location,const DeepCollectionEquality().hash(_sourceIds),established,const DeepCollectionEquality().hash(_bestMonths),designation,description,photo);
}

@override
String toString() {
    return 'Park(id: $id, name: $name, country: $country, regions: $regions, location: $location, sourceIds: $sourceIds, established: $established, bestMonths: $bestMonths, designation: $designation, description: $description, photo: $photo)';
}


}

/// @nodoc
abstract mixin class _$ParkCopyWith<$Res> implements $ParkCopyWith<$Res> {
  factory _$ParkCopyWith(_Park value, $Res Function(_Park) _then) = __$ParkCopyWithImpl;
@override @useResult
$Res call({
 ParkId id, ParkName name, Country country, NonEmptyList<RegionCode> regions, GeoPoint location, List<SourceId> sourceIds, EstablishedYear established, Set<Month> bestMonths, ParkDesignation designation, Option<ParkDescription> description, Option<ParkPhoto> photo
});




}
/// @nodoc
class __$ParkCopyWithImpl<$Res>
    implements _$ParkCopyWith<$Res> {
  __$ParkCopyWithImpl(this._self, this._then);

  final _Park _self;
  final $Res Function(_Park) _then;

/// Create a copy of Park
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? country = null,Object? regions = null,Object? location = null,Object? sourceIds = null,Object? established = null,Object? bestMonths = null,Object? designation = null,Object? description = null,Object? photo = null,}) {
  return _then(_Park(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ParkId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as ParkName,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as Country,regions: null == regions ? _self.regions : regions // ignore: cast_nullable_to_non_nullable
as NonEmptyList<RegionCode>,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as GeoPoint,sourceIds: null == sourceIds ? _self._sourceIds : sourceIds // ignore: cast_nullable_to_non_nullable
as List<SourceId>,established: null == established ? _self.established : established // ignore: cast_nullable_to_non_nullable
as EstablishedYear,bestMonths: null == bestMonths ? _self._bestMonths : bestMonths // ignore: cast_nullable_to_non_nullable
as Set<Month>,designation: null == designation ? _self.designation : designation // ignore: cast_nullable_to_non_nullable
as ParkDesignation,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as Option<ParkDescription>,photo: null == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as Option<ParkPhoto>,
  ));
}


}

// dart format on
