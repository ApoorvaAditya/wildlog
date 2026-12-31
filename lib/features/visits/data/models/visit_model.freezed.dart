// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visit_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VisitModel {

 String get id; String get parkId; String get firstDay; String get lastDay; List<String> get companions; List<ActivityModel> get activities; List<PhotoRefModel> get photos; bool get passportStamp; bool get magnet; DateTime get updatedAt; String? get notes; int? get rating; String? get stayedAt;
/// Create a copy of VisitModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitModelCopyWith<VisitModel> get copyWith => _$VisitModelCopyWithImpl<VisitModel>(this as VisitModel, _$identity);

  /// Serializes this VisitModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VisitModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.parkId, _this.parkId) || other.parkId == _this.parkId)&&(identical(other.firstDay, _this.firstDay) || other.firstDay == _this.firstDay)&&(identical(other.lastDay, _this.lastDay) || other.lastDay == _this.lastDay)&&const DeepCollectionEquality().equals(other.companions, _this.companions)&&const DeepCollectionEquality().equals(other.activities, _this.activities)&&const DeepCollectionEquality().equals(other.photos, _this.photos)&&(identical(other.passportStamp, _this.passportStamp) || other.passportStamp == _this.passportStamp)&&(identical(other.magnet, _this.magnet) || other.magnet == _this.magnet)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.stayedAt, _this.stayedAt) || other.stayedAt == _this.stayedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VisitModel;
  return Object.hash(runtimeType,_this.id,_this.parkId,_this.firstDay,_this.lastDay,const DeepCollectionEquality().hash(_this.companions),const DeepCollectionEquality().hash(_this.activities),const DeepCollectionEquality().hash(_this.photos),_this.passportStamp,_this.magnet,_this.updatedAt,_this.notes,_this.rating,_this.stayedAt);
}

@override
String toString() {
  final _this = this as VisitModel;
  return 'VisitModel(id: ${_this.id}, parkId: ${_this.parkId}, firstDay: ${_this.firstDay}, lastDay: ${_this.lastDay}, companions: ${_this.companions}, activities: ${_this.activities}, photos: ${_this.photos}, passportStamp: ${_this.passportStamp}, magnet: ${_this.magnet}, updatedAt: ${_this.updatedAt}, notes: ${_this.notes}, rating: ${_this.rating}, stayedAt: ${_this.stayedAt})';
}


}

/// @nodoc
abstract mixin class $VisitModelCopyWith<$Res>  {
  factory $VisitModelCopyWith(VisitModel value, $Res Function(VisitModel) _then) = _$VisitModelCopyWithImpl;
@useResult
$Res call({
 String id, String parkId, String firstDay, String lastDay, List<String> companions, List<ActivityModel> activities, List<PhotoRefModel> photos, bool passportStamp, bool magnet, DateTime updatedAt, String? notes, int? rating, String? stayedAt
});




}
/// @nodoc
class _$VisitModelCopyWithImpl<$Res>
    implements $VisitModelCopyWith<$Res> {
  _$VisitModelCopyWithImpl(this._self, this._then);

  final VisitModel _self;
  final $Res Function(VisitModel) _then;

/// Create a copy of VisitModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? parkId = null,Object? firstDay = null,Object? lastDay = null,Object? companions = null,Object? activities = null,Object? photos = null,Object? passportStamp = null,Object? magnet = null,Object? updatedAt = null,Object? notes = freezed,Object? rating = freezed,Object? stayedAt = freezed,}) {
  return _then(VisitModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,parkId: null == parkId ? _self.parkId : parkId // ignore: cast_nullable_to_non_nullable
as String,firstDay: null == firstDay ? _self.firstDay : firstDay // ignore: cast_nullable_to_non_nullable
as String,lastDay: null == lastDay ? _self.lastDay : lastDay // ignore: cast_nullable_to_non_nullable
as String,companions: null == companions ? _self.companions : companions // ignore: cast_nullable_to_non_nullable
as List<String>,activities: null == activities ? _self.activities : activities // ignore: cast_nullable_to_non_nullable
as List<ActivityModel>,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<PhotoRefModel>,passportStamp: null == passportStamp ? _self.passportStamp : passportStamp // ignore: cast_nullable_to_non_nullable
as bool,magnet: null == magnet ? _self.magnet : magnet // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,stayedAt: freezed == stayedAt ? _self.stayedAt : stayedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VisitModel].
extension VisitModelPatterns on VisitModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VisitModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VisitModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VisitModel value)  $default,){
final _that = this;
switch (_that) {
case _VisitModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VisitModel value)?  $default,){
final _that = this;
switch (_that) {
case _VisitModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String parkId,  String firstDay,  String lastDay,  List<String> companions,  List<ActivityModel> activities,  List<PhotoRefModel> photos,  bool passportStamp,  bool magnet,  DateTime updatedAt,  String? notes,  int? rating,  String? stayedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VisitModel() when $default != null:
return $default(_that.id,_that.parkId,_that.firstDay,_that.lastDay,_that.companions,_that.activities,_that.photos,_that.passportStamp,_that.magnet,_that.updatedAt,_that.notes,_that.rating,_that.stayedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String parkId,  String firstDay,  String lastDay,  List<String> companions,  List<ActivityModel> activities,  List<PhotoRefModel> photos,  bool passportStamp,  bool magnet,  DateTime updatedAt,  String? notes,  int? rating,  String? stayedAt)  $default,) {final _that = this;
switch (_that) {
case _VisitModel():
return $default(_that.id,_that.parkId,_that.firstDay,_that.lastDay,_that.companions,_that.activities,_that.photos,_that.passportStamp,_that.magnet,_that.updatedAt,_that.notes,_that.rating,_that.stayedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String parkId,  String firstDay,  String lastDay,  List<String> companions,  List<ActivityModel> activities,  List<PhotoRefModel> photos,  bool passportStamp,  bool magnet,  DateTime updatedAt,  String? notes,  int? rating,  String? stayedAt)?  $default,) {final _that = this;
switch (_that) {
case _VisitModel() when $default != null:
return $default(_that.id,_that.parkId,_that.firstDay,_that.lastDay,_that.companions,_that.activities,_that.photos,_that.passportStamp,_that.magnet,_that.updatedAt,_that.notes,_that.rating,_that.stayedAt);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class _VisitModel extends VisitModel {
  const _VisitModel({required this.id, required this.parkId, required this.firstDay, required this.lastDay, required  List<String> companions, required  List<ActivityModel> activities, required  List<PhotoRefModel> photos, required this.passportStamp, required this.magnet, required this.updatedAt, this.notes, this.rating, this.stayedAt}): _companions = companions,_activities = activities,_photos = photos,super._();
  factory _VisitModel.fromJson(Map<String, dynamic> json) => _$VisitModelFromJson(json);

@override final  String id;
@override final  String parkId;
@override final  String firstDay;
@override final  String lastDay;
 final  List<String> _companions;
@override List<String> get companions {
  if (_companions is EqualUnmodifiableListView) return _companions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_companions);
}

 final  List<ActivityModel> _activities;
@override List<ActivityModel> get activities {
  if (_activities is EqualUnmodifiableListView) return _activities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activities);
}

 final  List<PhotoRefModel> _photos;
@override List<PhotoRefModel> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

@override final  bool passportStamp;
@override final  bool magnet;
@override final  DateTime updatedAt;
@override final  String? notes;
@override final  int? rating;
@override final  String? stayedAt;

/// Create a copy of VisitModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisitModelCopyWith<_VisitModel> get copyWith => __$VisitModelCopyWithImpl<_VisitModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VisitModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisitModel&&(identical(other.id, id) || other.id == id)&&(identical(other.parkId, parkId) || other.parkId == parkId)&&(identical(other.firstDay, firstDay) || other.firstDay == firstDay)&&(identical(other.lastDay, lastDay) || other.lastDay == lastDay)&&const DeepCollectionEquality().equals(other.companions, _companions)&&const DeepCollectionEquality().equals(other.activities, _activities)&&const DeepCollectionEquality().equals(other.photos, _photos)&&(identical(other.passportStamp, passportStamp) || other.passportStamp == passportStamp)&&(identical(other.magnet, magnet) || other.magnet == magnet)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.stayedAt, stayedAt) || other.stayedAt == stayedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,parkId,firstDay,lastDay,const DeepCollectionEquality().hash(_companions),const DeepCollectionEquality().hash(_activities),const DeepCollectionEquality().hash(_photos),passportStamp,magnet,updatedAt,notes,rating,stayedAt);
}

@override
String toString() {
    return 'VisitModel(id: $id, parkId: $parkId, firstDay: $firstDay, lastDay: $lastDay, companions: $companions, activities: $activities, photos: $photos, passportStamp: $passportStamp, magnet: $magnet, updatedAt: $updatedAt, notes: $notes, rating: $rating, stayedAt: $stayedAt)';
}


}

/// @nodoc
abstract mixin class _$VisitModelCopyWith<$Res> implements $VisitModelCopyWith<$Res> {
  factory _$VisitModelCopyWith(_VisitModel value, $Res Function(_VisitModel) _then) = __$VisitModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String parkId, String firstDay, String lastDay, List<String> companions, List<ActivityModel> activities, List<PhotoRefModel> photos, bool passportStamp, bool magnet, DateTime updatedAt, String? notes, int? rating, String? stayedAt
});




}
/// @nodoc
class __$VisitModelCopyWithImpl<$Res>
    implements _$VisitModelCopyWith<$Res> {
  __$VisitModelCopyWithImpl(this._self, this._then);

  final _VisitModel _self;
  final $Res Function(_VisitModel) _then;

/// Create a copy of VisitModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? parkId = null,Object? firstDay = null,Object? lastDay = null,Object? companions = null,Object? activities = null,Object? photos = null,Object? passportStamp = null,Object? magnet = null,Object? updatedAt = null,Object? notes = freezed,Object? rating = freezed,Object? stayedAt = freezed,}) {
  return _then(_VisitModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,parkId: null == parkId ? _self.parkId : parkId // ignore: cast_nullable_to_non_nullable
as String,firstDay: null == firstDay ? _self.firstDay : firstDay // ignore: cast_nullable_to_non_nullable
as String,lastDay: null == lastDay ? _self.lastDay : lastDay // ignore: cast_nullable_to_non_nullable
as String,companions: null == companions ? _self._companions : companions // ignore: cast_nullable_to_non_nullable
as List<String>,activities: null == activities ? _self._activities : activities // ignore: cast_nullable_to_non_nullable
as List<ActivityModel>,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<PhotoRefModel>,passportStamp: null == passportStamp ? _self.passportStamp : passportStamp // ignore: cast_nullable_to_non_nullable
as bool,magnet: null == magnet ? _self.magnet : magnet // ignore: cast_nullable_to_non_nullable
as bool,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int?,stayedAt: freezed == stayedAt ? _self.stayedAt : stayedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ActivityModel {

 String get id; String get name; String? get date; String? get notes; String? get allTrailsUrl; TrailStatsModel? get stats;
/// Create a copy of ActivityModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActivityModelCopyWith<ActivityModel> get copyWith => _$ActivityModelCopyWithImpl<ActivityModel>(this as ActivityModel, _$identity);

  /// Serializes this ActivityModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActivityModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActivityModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.allTrailsUrl, _this.allTrailsUrl) || other.allTrailsUrl == _this.allTrailsUrl)&&(identical(other.stats, _this.stats) || other.stats == _this.stats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActivityModel;
  return Object.hash(runtimeType,_this.id,_this.name,_this.date,_this.notes,_this.allTrailsUrl,_this.stats);
}

@override
String toString() {
  final _this = this as ActivityModel;
  return 'ActivityModel(id: ${_this.id}, name: ${_this.name}, date: ${_this.date}, notes: ${_this.notes}, allTrailsUrl: ${_this.allTrailsUrl}, stats: ${_this.stats})';
}


}

/// @nodoc
abstract mixin class $ActivityModelCopyWith<$Res>  {
  factory $ActivityModelCopyWith(ActivityModel value, $Res Function(ActivityModel) _then) = _$ActivityModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? date, String? notes, String? allTrailsUrl, TrailStatsModel? stats
});


$TrailStatsModelCopyWith<$Res>? get stats;

}
/// @nodoc
class _$ActivityModelCopyWithImpl<$Res>
    implements $ActivityModelCopyWith<$Res> {
  _$ActivityModelCopyWithImpl(this._self, this._then);

  final ActivityModel _self;
  final $Res Function(ActivityModel) _then;

/// Create a copy of ActivityModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? date = freezed,Object? notes = freezed,Object? allTrailsUrl = freezed,Object? stats = freezed,}) {
  return _then(ActivityModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,allTrailsUrl: freezed == allTrailsUrl ? _self.allTrailsUrl : allTrailsUrl // ignore: cast_nullable_to_non_nullable
as String?,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as TrailStatsModel?,
  ));
}
/// Create a copy of ActivityModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrailStatsModelCopyWith<$Res>? get stats {
    if (_self.stats == null) {
    return null;
  }

  return $TrailStatsModelCopyWith<$Res>(_self.stats!, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// Adds pattern-matching-related methods to [ActivityModel].
extension ActivityModelPatterns on ActivityModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActivityModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActivityModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActivityModel value)  $default,){
final _that = this;
switch (_that) {
case _ActivityModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActivityModel value)?  $default,){
final _that = this;
switch (_that) {
case _ActivityModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? date,  String? notes,  String? allTrailsUrl,  TrailStatsModel? stats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActivityModel() when $default != null:
return $default(_that.id,_that.name,_that.date,_that.notes,_that.allTrailsUrl,_that.stats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? date,  String? notes,  String? allTrailsUrl,  TrailStatsModel? stats)  $default,) {final _that = this;
switch (_that) {
case _ActivityModel():
return $default(_that.id,_that.name,_that.date,_that.notes,_that.allTrailsUrl,_that.stats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? date,  String? notes,  String? allTrailsUrl,  TrailStatsModel? stats)?  $default,) {final _that = this;
switch (_that) {
case _ActivityModel() when $default != null:
return $default(_that.id,_that.name,_that.date,_that.notes,_that.allTrailsUrl,_that.stats);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class _ActivityModel extends ActivityModel {
  const _ActivityModel({required this.id, required this.name, this.date, this.notes, this.allTrailsUrl, this.stats}): super._();
  factory _ActivityModel.fromJson(Map<String, dynamic> json) => _$ActivityModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? date;
@override final  String? notes;
@override final  String? allTrailsUrl;
@override final  TrailStatsModel? stats;

/// Create a copy of ActivityModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActivityModelCopyWith<_ActivityModel> get copyWith => __$ActivityModelCopyWithImpl<_ActivityModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActivityModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActivityModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.date, date) || other.date == date)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.allTrailsUrl, allTrailsUrl) || other.allTrailsUrl == allTrailsUrl)&&(identical(other.stats, stats) || other.stats == stats));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,date,notes,allTrailsUrl,stats);
}

@override
String toString() {
    return 'ActivityModel(id: $id, name: $name, date: $date, notes: $notes, allTrailsUrl: $allTrailsUrl, stats: $stats)';
}


}

/// @nodoc
abstract mixin class _$ActivityModelCopyWith<$Res> implements $ActivityModelCopyWith<$Res> {
  factory _$ActivityModelCopyWith(_ActivityModel value, $Res Function(_ActivityModel) _then) = __$ActivityModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? date, String? notes, String? allTrailsUrl, TrailStatsModel? stats
});


@override $TrailStatsModelCopyWith<$Res>? get stats;

}
/// @nodoc
class __$ActivityModelCopyWithImpl<$Res>
    implements _$ActivityModelCopyWith<$Res> {
  __$ActivityModelCopyWithImpl(this._self, this._then);

  final _ActivityModel _self;
  final $Res Function(_ActivityModel) _then;

/// Create a copy of ActivityModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? date = freezed,Object? notes = freezed,Object? allTrailsUrl = freezed,Object? stats = freezed,}) {
  return _then(_ActivityModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,allTrailsUrl: freezed == allTrailsUrl ? _self.allTrailsUrl : allTrailsUrl // ignore: cast_nullable_to_non_nullable
as String?,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as TrailStatsModel?,
  ));
}

/// Create a copy of ActivityModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrailStatsModelCopyWith<$Res>? get stats {
    if (_self.stats == null) {
    return null;
  }

  return $TrailStatsModelCopyWith<$Res>(_self.stats!, (value) {
    return _then(_self.copyWith(stats: value));
  });
}
}


/// @nodoc
mixin _$TrailStatsModel {

 double get distanceMeters; double get elevationGainMeters; int get durationSeconds;
/// Create a copy of TrailStatsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrailStatsModelCopyWith<TrailStatsModel> get copyWith => _$TrailStatsModelCopyWithImpl<TrailStatsModel>(this as TrailStatsModel, _$identity);

  /// Serializes this TrailStatsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrailStatsModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrailStatsModel&&(identical(other.distanceMeters, _this.distanceMeters) || other.distanceMeters == _this.distanceMeters)&&(identical(other.elevationGainMeters, _this.elevationGainMeters) || other.elevationGainMeters == _this.elevationGainMeters)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrailStatsModel;
  return Object.hash(runtimeType,_this.distanceMeters,_this.elevationGainMeters,_this.durationSeconds);
}

@override
String toString() {
  final _this = this as TrailStatsModel;
  return 'TrailStatsModel(distanceMeters: ${_this.distanceMeters}, elevationGainMeters: ${_this.elevationGainMeters}, durationSeconds: ${_this.durationSeconds})';
}


}

/// @nodoc
abstract mixin class $TrailStatsModelCopyWith<$Res>  {
  factory $TrailStatsModelCopyWith(TrailStatsModel value, $Res Function(TrailStatsModel) _then) = _$TrailStatsModelCopyWithImpl;
@useResult
$Res call({
 double distanceMeters, double elevationGainMeters, int durationSeconds
});




}
/// @nodoc
class _$TrailStatsModelCopyWithImpl<$Res>
    implements $TrailStatsModelCopyWith<$Res> {
  _$TrailStatsModelCopyWithImpl(this._self, this._then);

  final TrailStatsModel _self;
  final $Res Function(TrailStatsModel) _then;

/// Create a copy of TrailStatsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? distanceMeters = null,Object? elevationGainMeters = null,Object? durationSeconds = null,}) {
  return _then(TrailStatsModel(
distanceMeters: null == distanceMeters ? _self.distanceMeters : distanceMeters // ignore: cast_nullable_to_non_nullable
as double,elevationGainMeters: null == elevationGainMeters ? _self.elevationGainMeters : elevationGainMeters // ignore: cast_nullable_to_non_nullable
as double,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TrailStatsModel].
extension TrailStatsModelPatterns on TrailStatsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrailStatsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrailStatsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrailStatsModel value)  $default,){
final _that = this;
switch (_that) {
case _TrailStatsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrailStatsModel value)?  $default,){
final _that = this;
switch (_that) {
case _TrailStatsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double distanceMeters,  double elevationGainMeters,  int durationSeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrailStatsModel() when $default != null:
return $default(_that.distanceMeters,_that.elevationGainMeters,_that.durationSeconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double distanceMeters,  double elevationGainMeters,  int durationSeconds)  $default,) {final _that = this;
switch (_that) {
case _TrailStatsModel():
return $default(_that.distanceMeters,_that.elevationGainMeters,_that.durationSeconds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double distanceMeters,  double elevationGainMeters,  int durationSeconds)?  $default,) {final _that = this;
switch (_that) {
case _TrailStatsModel() when $default != null:
return $default(_that.distanceMeters,_that.elevationGainMeters,_that.durationSeconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrailStatsModel extends TrailStatsModel {
  const _TrailStatsModel({required this.distanceMeters, required this.elevationGainMeters, required this.durationSeconds}): super._();
  factory _TrailStatsModel.fromJson(Map<String, dynamic> json) => _$TrailStatsModelFromJson(json);

@override final  double distanceMeters;
@override final  double elevationGainMeters;
@override final  int durationSeconds;

/// Create a copy of TrailStatsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrailStatsModelCopyWith<_TrailStatsModel> get copyWith => __$TrailStatsModelCopyWithImpl<_TrailStatsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrailStatsModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrailStatsModel&&(identical(other.distanceMeters, distanceMeters) || other.distanceMeters == distanceMeters)&&(identical(other.elevationGainMeters, elevationGainMeters) || other.elevationGainMeters == elevationGainMeters)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,distanceMeters,elevationGainMeters,durationSeconds);
}

@override
String toString() {
    return 'TrailStatsModel(distanceMeters: $distanceMeters, elevationGainMeters: $elevationGainMeters, durationSeconds: $durationSeconds)';
}


}

/// @nodoc
abstract mixin class _$TrailStatsModelCopyWith<$Res> implements $TrailStatsModelCopyWith<$Res> {
  factory _$TrailStatsModelCopyWith(_TrailStatsModel value, $Res Function(_TrailStatsModel) _then) = __$TrailStatsModelCopyWithImpl;
@override @useResult
$Res call({
 double distanceMeters, double elevationGainMeters, int durationSeconds
});




}
/// @nodoc
class __$TrailStatsModelCopyWithImpl<$Res>
    implements _$TrailStatsModelCopyWith<$Res> {
  __$TrailStatsModelCopyWithImpl(this._self, this._then);

  final _TrailStatsModel _self;
  final $Res Function(_TrailStatsModel) _then;

/// Create a copy of TrailStatsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? distanceMeters = null,Object? elevationGainMeters = null,Object? durationSeconds = null,}) {
  return _then(_TrailStatsModel(
distanceMeters: null == distanceMeters ? _self.distanceMeters : distanceMeters // ignore: cast_nullable_to_non_nullable
as double,elevationGainMeters: null == elevationGainMeters ? _self.elevationGainMeters : elevationGainMeters // ignore: cast_nullable_to_non_nullable
as double,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PhotoRefModel {

 String get kind; String get value;
/// Create a copy of PhotoRefModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoRefModelCopyWith<PhotoRefModel> get copyWith => _$PhotoRefModelCopyWithImpl<PhotoRefModel>(this as PhotoRefModel, _$identity);

  /// Serializes this PhotoRefModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PhotoRefModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoRefModel&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.value, _this.value) || other.value == _this.value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PhotoRefModel;
  return Object.hash(runtimeType,_this.kind,_this.value);
}

@override
String toString() {
  final _this = this as PhotoRefModel;
  return 'PhotoRefModel(kind: ${_this.kind}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $PhotoRefModelCopyWith<$Res>  {
  factory $PhotoRefModelCopyWith(PhotoRefModel value, $Res Function(PhotoRefModel) _then) = _$PhotoRefModelCopyWithImpl;
@useResult
$Res call({
 String kind, String value
});




}
/// @nodoc
class _$PhotoRefModelCopyWithImpl<$Res>
    implements $PhotoRefModelCopyWith<$Res> {
  _$PhotoRefModelCopyWithImpl(this._self, this._then);

  final PhotoRefModel _self;
  final $Res Function(PhotoRefModel) _then;

/// Create a copy of PhotoRefModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? value = null,}) {
  return _then(PhotoRefModel(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PhotoRefModel].
extension PhotoRefModelPatterns on PhotoRefModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhotoRefModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhotoRefModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhotoRefModel value)  $default,){
final _that = this;
switch (_that) {
case _PhotoRefModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhotoRefModel value)?  $default,){
final _that = this;
switch (_that) {
case _PhotoRefModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhotoRefModel() when $default != null:
return $default(_that.kind,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  String value)  $default,) {final _that = this;
switch (_that) {
case _PhotoRefModel():
return $default(_that.kind,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  String value)?  $default,) {final _that = this;
switch (_that) {
case _PhotoRefModel() when $default != null:
return $default(_that.kind,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhotoRefModel extends PhotoRefModel {
  const _PhotoRefModel({required this.kind, required this.value}): super._();
  factory _PhotoRefModel.fromJson(Map<String, dynamic> json) => _$PhotoRefModelFromJson(json);

@override final  String kind;
@override final  String value;

/// Create a copy of PhotoRefModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhotoRefModelCopyWith<_PhotoRefModel> get copyWith => __$PhotoRefModelCopyWithImpl<_PhotoRefModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhotoRefModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhotoRefModel&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,value);
}

@override
String toString() {
    return 'PhotoRefModel(kind: $kind, value: $value)';
}


}

/// @nodoc
abstract mixin class _$PhotoRefModelCopyWith<$Res> implements $PhotoRefModelCopyWith<$Res> {
  factory _$PhotoRefModelCopyWith(_PhotoRefModel value, $Res Function(_PhotoRefModel) _then) = __$PhotoRefModelCopyWithImpl;
@override @useResult
$Res call({
 String kind, String value
});




}
/// @nodoc
class __$PhotoRefModelCopyWithImpl<$Res>
    implements _$PhotoRefModelCopyWith<$Res> {
  __$PhotoRefModelCopyWithImpl(this._self, this._then);

  final _PhotoRefModel _self;
  final $Res Function(_PhotoRefModel) _then;

/// Create a copy of PhotoRefModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? value = null,}) {
  return _then(_PhotoRefModel(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
