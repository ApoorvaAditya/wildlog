// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_status_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ParkStatusEntry {

 ParkStatus get status; DateTime get updatedAt;
/// Create a copy of ParkStatusEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkStatusEntryCopyWith<ParkStatusEntry> get copyWith => _$ParkStatusEntryCopyWithImpl<ParkStatusEntry>(this as ParkStatusEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ParkStatusEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkStatusEntry&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as ParkStatusEntry;
  return Object.hash(runtimeType,_this.status,_this.updatedAt);
}

@override
String toString() {
  final _this = this as ParkStatusEntry;
  return 'ParkStatusEntry(status: ${_this.status}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ParkStatusEntryCopyWith<$Res>  {
  factory $ParkStatusEntryCopyWith(ParkStatusEntry value, $Res Function(ParkStatusEntry) _then) = _$ParkStatusEntryCopyWithImpl;
@useResult
$Res call({
 ParkStatus status, DateTime updatedAt
});




}
/// @nodoc
class _$ParkStatusEntryCopyWithImpl<$Res>
    implements $ParkStatusEntryCopyWith<$Res> {
  _$ParkStatusEntryCopyWithImpl(this._self, this._then);

  final ParkStatusEntry _self;
  final $Res Function(ParkStatusEntry) _then;

/// Create a copy of ParkStatusEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? updatedAt = null,}) {
  return _then(ParkStatusEntry(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ParkStatus,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ParkStatusEntry].
extension ParkStatusEntryPatterns on ParkStatusEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkStatusEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkStatusEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkStatusEntry value)  $default,){
final _that = this;
switch (_that) {
case _ParkStatusEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkStatusEntry value)?  $default,){
final _that = this;
switch (_that) {
case _ParkStatusEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ParkStatus status,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkStatusEntry() when $default != null:
return $default(_that.status,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ParkStatus status,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ParkStatusEntry():
return $default(_that.status,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ParkStatus status,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ParkStatusEntry() when $default != null:
return $default(_that.status,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _ParkStatusEntry implements ParkStatusEntry {
  const _ParkStatusEntry({required this.status, required this.updatedAt});
  

@override final  ParkStatus status;
@override final  DateTime updatedAt;

/// Create a copy of ParkStatusEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkStatusEntryCopyWith<_ParkStatusEntry> get copyWith => __$ParkStatusEntryCopyWithImpl<_ParkStatusEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkStatusEntry&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,updatedAt);
}

@override
String toString() {
    return 'ParkStatusEntry(status: $status, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ParkStatusEntryCopyWith<$Res> implements $ParkStatusEntryCopyWith<$Res> {
  factory _$ParkStatusEntryCopyWith(_ParkStatusEntry value, $Res Function(_ParkStatusEntry) _then) = __$ParkStatusEntryCopyWithImpl;
@override @useResult
$Res call({
 ParkStatus status, DateTime updatedAt
});




}
/// @nodoc
class __$ParkStatusEntryCopyWithImpl<$Res>
    implements _$ParkStatusEntryCopyWith<$Res> {
  __$ParkStatusEntryCopyWithImpl(this._self, this._then);

  final _ParkStatusEntry _self;
  final $Res Function(_ParkStatusEntry) _then;

/// Create a copy of ParkStatusEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? updatedAt = null,}) {
  return _then(_ParkStatusEntry(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ParkStatus,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
