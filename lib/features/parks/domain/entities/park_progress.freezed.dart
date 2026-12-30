// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ParkProgress {

 Map<ParkId, ParkStatusEntry> get entries;
/// Create a copy of ParkProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkProgressCopyWith<ParkProgress> get copyWith => _$ParkProgressCopyWithImpl<ParkProgress>(this as ParkProgress, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ParkProgress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkProgress&&const DeepCollectionEquality().equals(other.entries, _this.entries));
}


@override
int get hashCode {
  final _this = this as ParkProgress;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.entries));
}

@override
String toString() {
  final _this = this as ParkProgress;
  return 'ParkProgress(entries: ${_this.entries})';
}


}

/// @nodoc
abstract mixin class $ParkProgressCopyWith<$Res>  {
  factory $ParkProgressCopyWith(ParkProgress value, $Res Function(ParkProgress) _then) = _$ParkProgressCopyWithImpl;
@useResult
$Res call({
 Map<ParkId, ParkStatusEntry> entries
});




}
/// @nodoc
class _$ParkProgressCopyWithImpl<$Res>
    implements $ParkProgressCopyWith<$Res> {
  _$ParkProgressCopyWithImpl(this._self, this._then);

  final ParkProgress _self;
  final $Res Function(ParkProgress) _then;

/// Create a copy of ParkProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entries = null,}) {
  return _then(ParkProgress(
entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as Map<ParkId, ParkStatusEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [ParkProgress].
extension ParkProgressPatterns on ParkProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkProgress value)  $default,){
final _that = this;
switch (_that) {
case _ParkProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkProgress value)?  $default,){
final _that = this;
switch (_that) {
case _ParkProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<ParkId, ParkStatusEntry> entries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkProgress() when $default != null:
return $default(_that.entries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<ParkId, ParkStatusEntry> entries)  $default,) {final _that = this;
switch (_that) {
case _ParkProgress():
return $default(_that.entries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<ParkId, ParkStatusEntry> entries)?  $default,) {final _that = this;
switch (_that) {
case _ParkProgress() when $default != null:
return $default(_that.entries);case _:
  return null;

}
}

}

/// @nodoc


class _ParkProgress extends ParkProgress {
  const _ParkProgress({required  Map<ParkId, ParkStatusEntry> entries}): _entries = entries,super._();
  

 final  Map<ParkId, ParkStatusEntry> _entries;
@override Map<ParkId, ParkStatusEntry> get entries {
  if (_entries is EqualUnmodifiableMapView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_entries);
}


/// Create a copy of ParkProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkProgressCopyWith<_ParkProgress> get copyWith => __$ParkProgressCopyWithImpl<_ParkProgress>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkProgress&&const DeepCollectionEquality().equals(other.entries, _entries));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_entries));
}

@override
String toString() {
    return 'ParkProgress(entries: $entries)';
}


}

/// @nodoc
abstract mixin class _$ParkProgressCopyWith<$Res> implements $ParkProgressCopyWith<$Res> {
  factory _$ParkProgressCopyWith(_ParkProgress value, $Res Function(_ParkProgress) _then) = __$ParkProgressCopyWithImpl;
@override @useResult
$Res call({
 Map<ParkId, ParkStatusEntry> entries
});




}
/// @nodoc
class __$ParkProgressCopyWithImpl<$Res>
    implements _$ParkProgressCopyWith<$Res> {
  __$ParkProgressCopyWithImpl(this._self, this._then);

  final _ParkProgress _self;
  final $Res Function(_ParkProgress) _then;

/// Create a copy of ParkProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entries = null,}) {
  return _then(_ParkProgress(
entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as Map<ParkId, ParkStatusEntry>,
  ));
}


}

// dart format on
