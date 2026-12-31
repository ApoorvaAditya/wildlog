// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Activity {

 UniqueId get id; ActivityName get name; Option<CalendarDate> get date; Option<VisitNotes> get notes; Option<AllTrailsUrl> get allTrails; Option<TrailStats> get stats;
/// Create a copy of Activity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActivityCopyWith<Activity> get copyWith => _$ActivityCopyWithImpl<Activity>(this as Activity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Activity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Activity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.allTrails, _this.allTrails) || other.allTrails == _this.allTrails)&&(identical(other.stats, _this.stats) || other.stats == _this.stats));
}


@override
int get hashCode {
  final _this = this as Activity;
  return Object.hash(runtimeType,_this.id,_this.name,_this.date,_this.notes,_this.allTrails,_this.stats);
}

@override
String toString() {
  final _this = this as Activity;
  return 'Activity(id: ${_this.id}, name: ${_this.name}, date: ${_this.date}, notes: ${_this.notes}, allTrails: ${_this.allTrails}, stats: ${_this.stats})';
}


}

/// @nodoc
abstract mixin class $ActivityCopyWith<$Res>  {
  factory $ActivityCopyWith(Activity value, $Res Function(Activity) _then) = _$ActivityCopyWithImpl;
@useResult
$Res call({
 UniqueId id, ActivityName name, Option<CalendarDate> date, Option<VisitNotes> notes, Option<AllTrailsUrl> allTrails, Option<TrailStats> stats
});




}
/// @nodoc
class _$ActivityCopyWithImpl<$Res>
    implements $ActivityCopyWith<$Res> {
  _$ActivityCopyWithImpl(this._self, this._then);

  final Activity _self;
  final $Res Function(Activity) _then;

/// Create a copy of Activity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? date = null,Object? notes = null,Object? allTrails = null,Object? stats = null,}) {
  return _then(Activity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as ActivityName,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as Option<CalendarDate>,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as Option<VisitNotes>,allTrails: null == allTrails ? _self.allTrails : allTrails // ignore: cast_nullable_to_non_nullable
as Option<AllTrailsUrl>,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as Option<TrailStats>,
  ));
}

}


/// Adds pattern-matching-related methods to [Activity].
extension ActivityPatterns on Activity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Activity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Activity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Activity value)  $default,){
final _that = this;
switch (_that) {
case _Activity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Activity value)?  $default,){
final _that = this;
switch (_that) {
case _Activity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( UniqueId id,  ActivityName name,  Option<CalendarDate> date,  Option<VisitNotes> notes,  Option<AllTrailsUrl> allTrails,  Option<TrailStats> stats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Activity() when $default != null:
return $default(_that.id,_that.name,_that.date,_that.notes,_that.allTrails,_that.stats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( UniqueId id,  ActivityName name,  Option<CalendarDate> date,  Option<VisitNotes> notes,  Option<AllTrailsUrl> allTrails,  Option<TrailStats> stats)  $default,) {final _that = this;
switch (_that) {
case _Activity():
return $default(_that.id,_that.name,_that.date,_that.notes,_that.allTrails,_that.stats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( UniqueId id,  ActivityName name,  Option<CalendarDate> date,  Option<VisitNotes> notes,  Option<AllTrailsUrl> allTrails,  Option<TrailStats> stats)?  $default,) {final _that = this;
switch (_that) {
case _Activity() when $default != null:
return $default(_that.id,_that.name,_that.date,_that.notes,_that.allTrails,_that.stats);case _:
  return null;

}
}

}

/// @nodoc


class _Activity implements Activity {
  const _Activity({required this.id, required this.name, required this.date, required this.notes, required this.allTrails, required this.stats});
  

@override final  UniqueId id;
@override final  ActivityName name;
@override final  Option<CalendarDate> date;
@override final  Option<VisitNotes> notes;
@override final  Option<AllTrailsUrl> allTrails;
@override final  Option<TrailStats> stats;

/// Create a copy of Activity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActivityCopyWith<_Activity> get copyWith => __$ActivityCopyWithImpl<_Activity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Activity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.date, date) || other.date == date)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.allTrails, allTrails) || other.allTrails == allTrails)&&(identical(other.stats, stats) || other.stats == stats));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,date,notes,allTrails,stats);
}

@override
String toString() {
    return 'Activity(id: $id, name: $name, date: $date, notes: $notes, allTrails: $allTrails, stats: $stats)';
}


}

/// @nodoc
abstract mixin class _$ActivityCopyWith<$Res> implements $ActivityCopyWith<$Res> {
  factory _$ActivityCopyWith(_Activity value, $Res Function(_Activity) _then) = __$ActivityCopyWithImpl;
@override @useResult
$Res call({
 UniqueId id, ActivityName name, Option<CalendarDate> date, Option<VisitNotes> notes, Option<AllTrailsUrl> allTrails, Option<TrailStats> stats
});




}
/// @nodoc
class __$ActivityCopyWithImpl<$Res>
    implements _$ActivityCopyWith<$Res> {
  __$ActivityCopyWithImpl(this._self, this._then);

  final _Activity _self;
  final $Res Function(_Activity) _then;

/// Create a copy of Activity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? date = null,Object? notes = null,Object? allTrails = null,Object? stats = null,}) {
  return _then(_Activity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as UniqueId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as ActivityName,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as Option<CalendarDate>,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as Option<VisitNotes>,allTrails: null == allTrails ? _self.allTrails : allTrails // ignore: cast_nullable_to_non_nullable
as Option<AllTrailsUrl>,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as Option<TrailStats>,
  ));
}


}

// dart format on
