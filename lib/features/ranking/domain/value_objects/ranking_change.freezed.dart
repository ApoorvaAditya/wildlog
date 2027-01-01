// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ranking_change.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RankingChange {

 ParkId get parkId;
/// Create a copy of RankingChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RankingChangeCopyWith<RankingChange> get copyWith => _$RankingChangeCopyWithImpl<RankingChange>(this as RankingChange, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RankingChange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingChange&&(identical(other.parkId, _this.parkId) || other.parkId == _this.parkId));
}


@override
int get hashCode {
  final _this = this as RankingChange;
  return Object.hash(runtimeType,_this.parkId);
}

@override
String toString() {
  final _this = this as RankingChange;
  return 'RankingChange(parkId: ${_this.parkId})';
}


}

/// @nodoc
abstract mixin class $RankingChangeCopyWith<$Res>  {
  factory $RankingChangeCopyWith(RankingChange value, $Res Function(RankingChange) _then) = _$RankingChangeCopyWithImpl;
@useResult
$Res call({
 ParkId parkId
});




}
/// @nodoc
class _$RankingChangeCopyWithImpl<$Res>
    implements $RankingChangeCopyWith<$Res> {
  _$RankingChangeCopyWithImpl(this._self, this._then);

  final RankingChange _self;
  final $Res Function(RankingChange) _then;

/// Create a copy of RankingChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? parkId = null,}) {
  return _then(_self.copyWith(
parkId: null == parkId ? _self.parkId : parkId // ignore: cast_nullable_to_non_nullable
as ParkId,
  ));
}

}


/// Adds pattern-matching-related methods to [RankingChange].
extension RankingChangePatterns on RankingChange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RankingParkAdded value)?  added,TResult Function( RankingParkRemoved value)?  removed,TResult Function( RankingParkMoved value)?  moved,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RankingParkAdded() when added != null:
return added(_that);case RankingParkRemoved() when removed != null:
return removed(_that);case RankingParkMoved() when moved != null:
return moved(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RankingParkAdded value)  added,required TResult Function( RankingParkRemoved value)  removed,required TResult Function( RankingParkMoved value)  moved,}){
final _that = this;
switch (_that) {
case RankingParkAdded():
return added(_that);case RankingParkRemoved():
return removed(_that);case RankingParkMoved():
return moved(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RankingParkAdded value)?  added,TResult? Function( RankingParkRemoved value)?  removed,TResult? Function( RankingParkMoved value)?  moved,}){
final _that = this;
switch (_that) {
case RankingParkAdded() when added != null:
return added(_that);case RankingParkRemoved() when removed != null:
return removed(_that);case RankingParkMoved() when moved != null:
return moved(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ParkId parkId)?  added,TResult Function( ParkId parkId)?  removed,TResult Function( ParkId parkId,  Option<ParkId> before)?  moved,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RankingParkAdded() when added != null:
return added(_that.parkId);case RankingParkRemoved() when removed != null:
return removed(_that.parkId);case RankingParkMoved() when moved != null:
return moved(_that.parkId,_that.before);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ParkId parkId)  added,required TResult Function( ParkId parkId)  removed,required TResult Function( ParkId parkId,  Option<ParkId> before)  moved,}) {final _that = this;
switch (_that) {
case RankingParkAdded():
return added(_that.parkId);case RankingParkRemoved():
return removed(_that.parkId);case RankingParkMoved():
return moved(_that.parkId,_that.before);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ParkId parkId)?  added,TResult? Function( ParkId parkId)?  removed,TResult? Function( ParkId parkId,  Option<ParkId> before)?  moved,}) {final _that = this;
switch (_that) {
case RankingParkAdded() when added != null:
return added(_that.parkId);case RankingParkRemoved() when removed != null:
return removed(_that.parkId);case RankingParkMoved() when moved != null:
return moved(_that.parkId,_that.before);case _:
  return null;

}
}

}

/// @nodoc


class RankingParkAdded implements RankingChange {
  const RankingParkAdded(this.parkId);
  

@override final  ParkId parkId;

/// Create a copy of RankingChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RankingParkAddedCopyWith<RankingParkAdded> get copyWith => _$RankingParkAddedCopyWithImpl<RankingParkAdded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingParkAdded&&(identical(other.parkId, parkId) || other.parkId == parkId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,parkId);
}

@override
String toString() {
    return 'RankingChange.added(parkId: $parkId)';
}


}

/// @nodoc
abstract mixin class $RankingParkAddedCopyWith<$Res> implements $RankingChangeCopyWith<$Res> {
  factory $RankingParkAddedCopyWith(RankingParkAdded value, $Res Function(RankingParkAdded) _then) = _$RankingParkAddedCopyWithImpl;
@override @useResult
$Res call({
 ParkId parkId
});




}
/// @nodoc
class _$RankingParkAddedCopyWithImpl<$Res>
    implements $RankingParkAddedCopyWith<$Res> {
  _$RankingParkAddedCopyWithImpl(this._self, this._then);

  final RankingParkAdded _self;
  final $Res Function(RankingParkAdded) _then;

/// Create a copy of RankingChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? parkId = null,}) {
  return _then(RankingParkAdded(
null == parkId ? _self.parkId : parkId // ignore: cast_nullable_to_non_nullable
as ParkId,
  ));
}


}

/// @nodoc


class RankingParkRemoved implements RankingChange {
  const RankingParkRemoved(this.parkId);
  

@override final  ParkId parkId;

/// Create a copy of RankingChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RankingParkRemovedCopyWith<RankingParkRemoved> get copyWith => _$RankingParkRemovedCopyWithImpl<RankingParkRemoved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingParkRemoved&&(identical(other.parkId, parkId) || other.parkId == parkId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,parkId);
}

@override
String toString() {
    return 'RankingChange.removed(parkId: $parkId)';
}


}

/// @nodoc
abstract mixin class $RankingParkRemovedCopyWith<$Res> implements $RankingChangeCopyWith<$Res> {
  factory $RankingParkRemovedCopyWith(RankingParkRemoved value, $Res Function(RankingParkRemoved) _then) = _$RankingParkRemovedCopyWithImpl;
@override @useResult
$Res call({
 ParkId parkId
});




}
/// @nodoc
class _$RankingParkRemovedCopyWithImpl<$Res>
    implements $RankingParkRemovedCopyWith<$Res> {
  _$RankingParkRemovedCopyWithImpl(this._self, this._then);

  final RankingParkRemoved _self;
  final $Res Function(RankingParkRemoved) _then;

/// Create a copy of RankingChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? parkId = null,}) {
  return _then(RankingParkRemoved(
null == parkId ? _self.parkId : parkId // ignore: cast_nullable_to_non_nullable
as ParkId,
  ));
}


}

/// @nodoc


class RankingParkMoved implements RankingChange {
  const RankingParkMoved({required this.parkId, required this.before});
  

@override final  ParkId parkId;
 final  Option<ParkId> before;

/// Create a copy of RankingChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RankingParkMovedCopyWith<RankingParkMoved> get copyWith => _$RankingParkMovedCopyWithImpl<RankingParkMoved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingParkMoved&&(identical(other.parkId, parkId) || other.parkId == parkId)&&(identical(other.before, before) || other.before == before));
}


@override
int get hashCode {
    return Object.hash(runtimeType,parkId,before);
}

@override
String toString() {
    return 'RankingChange.moved(parkId: $parkId, before: $before)';
}


}

/// @nodoc
abstract mixin class $RankingParkMovedCopyWith<$Res> implements $RankingChangeCopyWith<$Res> {
  factory $RankingParkMovedCopyWith(RankingParkMoved value, $Res Function(RankingParkMoved) _then) = _$RankingParkMovedCopyWithImpl;
@override @useResult
$Res call({
 ParkId parkId, Option<ParkId> before
});




}
/// @nodoc
class _$RankingParkMovedCopyWithImpl<$Res>
    implements $RankingParkMovedCopyWith<$Res> {
  _$RankingParkMovedCopyWithImpl(this._self, this._then);

  final RankingParkMoved _self;
  final $Res Function(RankingParkMoved) _then;

/// Create a copy of RankingChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? parkId = null,Object? before = null,}) {
  return _then(RankingParkMoved(
parkId: null == parkId ? _self.parkId : parkId // ignore: cast_nullable_to_non_nullable
as ParkId,before: null == before ? _self.before : before // ignore: cast_nullable_to_non_nullable
as Option<ParkId>,
  ));
}


}

// dart format on
