// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Visit {

 UniqueId get id; ParkId get parkId; VisitDates get dates; Option<VisitNotes> get notes; Option<VisitRating> get rating; List<PersonName> get companions; List<Activity> get activities; List<PhotoRef> get photos; Option<PlaceName> get stayedAt; Souvenirs get souvenirs; DateTime get updatedAt;
/// Create a copy of Visit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitCopyWith<Visit> get copyWith => _$VisitCopyWithImpl<Visit>(this as Visit, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Visit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Visit&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.parkId, _this.parkId) || other.parkId == _this.parkId)&&(identical(other.dates, _this.dates) || other.dates == _this.dates)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&const DeepCollectionEquality().equals(other.companions, _this.companions)&&const DeepCollectionEquality().equals(other.activities, _this.activities)&&const DeepCollectionEquality().equals(other.photos, _this.photos)&&(identical(other.stayedAt, _this.stayedAt) || other.stayedAt == _this.stayedAt)&&(identical(other.souvenirs, _this.souvenirs) || other.souvenirs == _this.souvenirs)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as Visit;
  return Object.hash(runtimeType,_this.id,_this.parkId,_this.dates,_this.notes,_this.rating,const DeepCollectionEquality().hash(_this.companions),const DeepCollectionEquality().hash(_this.activities),const DeepCollectionEquality().hash(_this.photos),_this.stayedAt,_this.souvenirs,_this.updatedAt);
}

@override
String toString() {
  final _this = this as Visit;
  return 'Visit(id: ${_this.id}, parkId: ${_this.parkId}, dates: ${_this.dates}, notes: ${_this.notes}, rating: ${_this.rating}, companions: ${_this.companions}, activities: ${_this.activities}, photos: ${_this.photos}, stayedAt: ${_this.stayedAt}, souvenirs: ${_this.souvenirs}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $VisitCopyWith<$Res>  {
  factory $VisitCopyWith(Visit value, $Res Function(Visit) _then) = _$VisitCopyWithImpl;
@useResult
$Res call({
 UniqueId id, ParkId parkId, VisitDates dates, Option<VisitNotes> notes, Option<VisitRating> rating, List<PersonName> companions, List<Activity> activities, List<PhotoRef> photos, Option<PlaceName> stayedAt, Souvenirs souvenirs, DateTime updatedAt
});


$SouvenirsCopyWith<$Res> get souvenirs;

}
/// @nodoc
class _$VisitCopyWithImpl<$Res>
    implements $VisitCopyWith<$Res> {
  _$VisitCopyWithImpl(this._self, this._then);

  final Visit _self;
  final $Res Function(Visit) _then;

/// Create a copy of Visit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? parkId = null,Object? dates = null,Object? notes = null,Object? rating = null,Object? companions = null,Object? activities = null,Object? photos = null,Object? stayedAt = null,Object? souvenirs = null,Object? updatedAt = null,}) {
  return _then(Visit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,parkId: null == parkId ? _self.parkId : parkId // ignore: cast_nullable_to_non_nullable
as ParkId,dates: null == dates ? _self.dates : dates // ignore: cast_nullable_to_non_nullable
as VisitDates,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as Option<VisitNotes>,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as Option<VisitRating>,companions: null == companions ? _self.companions : companions // ignore: cast_nullable_to_non_nullable
as List<PersonName>,activities: null == activities ? _self.activities : activities // ignore: cast_nullable_to_non_nullable
as List<Activity>,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<PhotoRef>,stayedAt: null == stayedAt ? _self.stayedAt : stayedAt // ignore: cast_nullable_to_non_nullable
as Option<PlaceName>,souvenirs: null == souvenirs ? _self.souvenirs : souvenirs // ignore: cast_nullable_to_non_nullable
as Souvenirs,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of Visit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SouvenirsCopyWith<$Res> get souvenirs {
  
  return $SouvenirsCopyWith<$Res>(_self.souvenirs, (value) {
    return _then(_self.copyWith(souvenirs: value));
  });
}
}


/// Adds pattern-matching-related methods to [Visit].
extension VisitPatterns on Visit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Visit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Visit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Visit value)  $default,){
final _that = this;
switch (_that) {
case _Visit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Visit value)?  $default,){
final _that = this;
switch (_that) {
case _Visit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UniqueId id,  ParkId parkId,  VisitDates dates,  Option<VisitNotes> notes,  Option<VisitRating> rating,  List<PersonName> companions,  List<Activity> activities,  List<PhotoRef> photos,  Option<PlaceName> stayedAt,  Souvenirs souvenirs,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Visit() when $default != null:
return $default(_that.id,_that.parkId,_that.dates,_that.notes,_that.rating,_that.companions,_that.activities,_that.photos,_that.stayedAt,_that.souvenirs,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UniqueId id,  ParkId parkId,  VisitDates dates,  Option<VisitNotes> notes,  Option<VisitRating> rating,  List<PersonName> companions,  List<Activity> activities,  List<PhotoRef> photos,  Option<PlaceName> stayedAt,  Souvenirs souvenirs,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Visit():
return $default(_that.id,_that.parkId,_that.dates,_that.notes,_that.rating,_that.companions,_that.activities,_that.photos,_that.stayedAt,_that.souvenirs,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UniqueId id,  ParkId parkId,  VisitDates dates,  Option<VisitNotes> notes,  Option<VisitRating> rating,  List<PersonName> companions,  List<Activity> activities,  List<PhotoRef> photos,  Option<PlaceName> stayedAt,  Souvenirs souvenirs,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Visit() when $default != null:
return $default(_that.id,_that.parkId,_that.dates,_that.notes,_that.rating,_that.companions,_that.activities,_that.photos,_that.stayedAt,_that.souvenirs,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _Visit implements Visit {
  const _Visit({required this.id, required this.parkId, required this.dates, required this.notes, required this.rating, required  List<PersonName> companions, required  List<Activity> activities, required  List<PhotoRef> photos, required this.stayedAt, required this.souvenirs, required this.updatedAt}): _companions = companions,_activities = activities,_photos = photos;
  

@override final  UniqueId id;
@override final  ParkId parkId;
@override final  VisitDates dates;
@override final  Option<VisitNotes> notes;
@override final  Option<VisitRating> rating;
 final  List<PersonName> _companions;
@override List<PersonName> get companions {
  if (_companions is EqualUnmodifiableListView) return _companions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_companions);
}

 final  List<Activity> _activities;
@override List<Activity> get activities {
  if (_activities is EqualUnmodifiableListView) return _activities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activities);
}

 final  List<PhotoRef> _photos;
@override List<PhotoRef> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

@override final  Option<PlaceName> stayedAt;
@override final  Souvenirs souvenirs;
@override final  DateTime updatedAt;

/// Create a copy of Visit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisitCopyWith<_Visit> get copyWith => __$VisitCopyWithImpl<_Visit>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Visit&&(identical(other.id, id) || other.id == id)&&(identical(other.parkId, parkId) || other.parkId == parkId)&&(identical(other.dates, dates) || other.dates == dates)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.rating, rating) || other.rating == rating)&&const DeepCollectionEquality().equals(other.companions, _companions)&&const DeepCollectionEquality().equals(other.activities, _activities)&&const DeepCollectionEquality().equals(other.photos, _photos)&&(identical(other.stayedAt, stayedAt) || other.stayedAt == stayedAt)&&(identical(other.souvenirs, souvenirs) || other.souvenirs == souvenirs)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,parkId,dates,notes,rating,const DeepCollectionEquality().hash(_companions),const DeepCollectionEquality().hash(_activities),const DeepCollectionEquality().hash(_photos),stayedAt,souvenirs,updatedAt);
}

@override
String toString() {
    return 'Visit(id: $id, parkId: $parkId, dates: $dates, notes: $notes, rating: $rating, companions: $companions, activities: $activities, photos: $photos, stayedAt: $stayedAt, souvenirs: $souvenirs, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$VisitCopyWith<$Res> implements $VisitCopyWith<$Res> {
  factory _$VisitCopyWith(_Visit value, $Res Function(_Visit) _then) = __$VisitCopyWithImpl;
@override @useResult
$Res call({
 UniqueId id, ParkId parkId, VisitDates dates, Option<VisitNotes> notes, Option<VisitRating> rating, List<PersonName> companions, List<Activity> activities, List<PhotoRef> photos, Option<PlaceName> stayedAt, Souvenirs souvenirs, DateTime updatedAt
});


@override $SouvenirsCopyWith<$Res> get souvenirs;

}
/// @nodoc
class __$VisitCopyWithImpl<$Res>
    implements _$VisitCopyWith<$Res> {
  __$VisitCopyWithImpl(this._self, this._then);

  final _Visit _self;
  final $Res Function(_Visit) _then;

/// Create a copy of Visit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? parkId = null,Object? dates = null,Object? notes = null,Object? rating = null,Object? companions = null,Object? activities = null,Object? photos = null,Object? stayedAt = null,Object? souvenirs = null,Object? updatedAt = null,}) {
  return _then(_Visit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,parkId: null == parkId ? _self.parkId : parkId // ignore: cast_nullable_to_non_nullable
as ParkId,dates: null == dates ? _self.dates : dates // ignore: cast_nullable_to_non_nullable
as VisitDates,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as Option<VisitNotes>,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as Option<VisitRating>,companions: null == companions ? _self._companions : companions // ignore: cast_nullable_to_non_nullable
as List<PersonName>,activities: null == activities ? _self._activities : activities // ignore: cast_nullable_to_non_nullable
as List<Activity>,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<PhotoRef>,stayedAt: null == stayedAt ? _self.stayedAt : stayedAt // ignore: cast_nullable_to_non_nullable
as Option<PlaceName>,souvenirs: null == souvenirs ? _self.souvenirs : souvenirs // ignore: cast_nullable_to_non_nullable
as Souvenirs,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of Visit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SouvenirsCopyWith<$Res> get souvenirs {
  
  return $SouvenirsCopyWith<$Res>(_self.souvenirs, (value) {
    return _then(_self.copyWith(souvenirs: value));
  });
}
}

// dart format on
