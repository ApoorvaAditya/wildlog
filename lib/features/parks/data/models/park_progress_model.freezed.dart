// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_progress_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ParkProgressModel {

 Map<String, ParkStatusEntryModel> get entries;
/// Create a copy of ParkProgressModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkProgressModelCopyWith<ParkProgressModel> get copyWith => _$ParkProgressModelCopyWithImpl<ParkProgressModel>(this as ParkProgressModel, _$identity);

  /// Serializes this ParkProgressModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParkProgressModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkProgressModel&&const DeepCollectionEquality().equals(other.entries, _this.entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParkProgressModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.entries));
}

@override
String toString() {
  final _this = this as ParkProgressModel;
  return 'ParkProgressModel(entries: ${_this.entries})';
}


}

/// @nodoc
abstract mixin class $ParkProgressModelCopyWith<$Res>  {
  factory $ParkProgressModelCopyWith(ParkProgressModel value, $Res Function(ParkProgressModel) _then) = _$ParkProgressModelCopyWithImpl;
@useResult
$Res call({
 Map<String, ParkStatusEntryModel> entries
});




}
/// @nodoc
class _$ParkProgressModelCopyWithImpl<$Res>
    implements $ParkProgressModelCopyWith<$Res> {
  _$ParkProgressModelCopyWithImpl(this._self, this._then);

  final ParkProgressModel _self;
  final $Res Function(ParkProgressModel) _then;

/// Create a copy of ParkProgressModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entries = null,}) {
  return _then(ParkProgressModel(
entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as Map<String, ParkStatusEntryModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [ParkProgressModel].
extension ParkProgressModelPatterns on ParkProgressModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkProgressModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkProgressModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkProgressModel value)  $default,){
final _that = this;
switch (_that) {
case _ParkProgressModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkProgressModel value)?  $default,){
final _that = this;
switch (_that) {
case _ParkProgressModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, ParkStatusEntryModel> entries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkProgressModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, ParkStatusEntryModel> entries)  $default,) {final _that = this;
switch (_that) {
case _ParkProgressModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, ParkStatusEntryModel> entries)?  $default,) {final _that = this;
switch (_that) {
case _ParkProgressModel() when $default != null:
return $default(_that.entries);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ParkProgressModel extends ParkProgressModel {
  const _ParkProgressModel({required  Map<String, ParkStatusEntryModel> entries}): _entries = entries,super._();
  factory _ParkProgressModel.fromJson(Map<String, dynamic> json) => _$ParkProgressModelFromJson(json);

 final  Map<String, ParkStatusEntryModel> _entries;
@override Map<String, ParkStatusEntryModel> get entries {
  if (_entries is EqualUnmodifiableMapView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_entries);
}


/// Create a copy of ParkProgressModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkProgressModelCopyWith<_ParkProgressModel> get copyWith => __$ParkProgressModelCopyWithImpl<_ParkProgressModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParkProgressModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkProgressModel&&const DeepCollectionEquality().equals(other.entries, _entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_entries));
}

@override
String toString() {
    return 'ParkProgressModel(entries: $entries)';
}


}

/// @nodoc
abstract mixin class _$ParkProgressModelCopyWith<$Res> implements $ParkProgressModelCopyWith<$Res> {
  factory _$ParkProgressModelCopyWith(_ParkProgressModel value, $Res Function(_ParkProgressModel) _then) = __$ParkProgressModelCopyWithImpl;
@override @useResult
$Res call({
 Map<String, ParkStatusEntryModel> entries
});




}
/// @nodoc
class __$ParkProgressModelCopyWithImpl<$Res>
    implements _$ParkProgressModelCopyWith<$Res> {
  __$ParkProgressModelCopyWithImpl(this._self, this._then);

  final _ParkProgressModel _self;
  final $Res Function(_ParkProgressModel) _then;

/// Create a copy of ParkProgressModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entries = null,}) {
  return _then(_ParkProgressModel(
entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as Map<String, ParkStatusEntryModel>,
  ));
}


}


/// @nodoc
mixin _$ParkStatusEntryModel {

 String get status; DateTime get updatedAt;
/// Create a copy of ParkStatusEntryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkStatusEntryModelCopyWith<ParkStatusEntryModel> get copyWith => _$ParkStatusEntryModelCopyWithImpl<ParkStatusEntryModel>(this as ParkStatusEntryModel, _$identity);

  /// Serializes this ParkStatusEntryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParkStatusEntryModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkStatusEntryModel&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParkStatusEntryModel;
  return Object.hash(runtimeType,_this.status,_this.updatedAt);
}

@override
String toString() {
  final _this = this as ParkStatusEntryModel;
  return 'ParkStatusEntryModel(status: ${_this.status}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ParkStatusEntryModelCopyWith<$Res>  {
  factory $ParkStatusEntryModelCopyWith(ParkStatusEntryModel value, $Res Function(ParkStatusEntryModel) _then) = _$ParkStatusEntryModelCopyWithImpl;
@useResult
$Res call({
 String status, DateTime updatedAt
});




}
/// @nodoc
class _$ParkStatusEntryModelCopyWithImpl<$Res>
    implements $ParkStatusEntryModelCopyWith<$Res> {
  _$ParkStatusEntryModelCopyWithImpl(this._self, this._then);

  final ParkStatusEntryModel _self;
  final $Res Function(ParkStatusEntryModel) _then;

/// Create a copy of ParkStatusEntryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? updatedAt = null,}) {
  return _then(ParkStatusEntryModel(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ParkStatusEntryModel].
extension ParkStatusEntryModelPatterns on ParkStatusEntryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkStatusEntryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkStatusEntryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkStatusEntryModel value)  $default,){
final _that = this;
switch (_that) {
case _ParkStatusEntryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkStatusEntryModel value)?  $default,){
final _that = this;
switch (_that) {
case _ParkStatusEntryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkStatusEntryModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ParkStatusEntryModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ParkStatusEntryModel() when $default != null:
return $default(_that.status,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParkStatusEntryModel extends ParkStatusEntryModel {
  const _ParkStatusEntryModel({required this.status, required this.updatedAt}): super._();
  factory _ParkStatusEntryModel.fromJson(Map<String, dynamic> json) => _$ParkStatusEntryModelFromJson(json);

@override final  String status;
@override final  DateTime updatedAt;

/// Create a copy of ParkStatusEntryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkStatusEntryModelCopyWith<_ParkStatusEntryModel> get copyWith => __$ParkStatusEntryModelCopyWithImpl<_ParkStatusEntryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParkStatusEntryModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkStatusEntryModel&&(identical(other.status, status) || other.status == status)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,updatedAt);
}

@override
String toString() {
    return 'ParkStatusEntryModel(status: $status, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ParkStatusEntryModelCopyWith<$Res> implements $ParkStatusEntryModelCopyWith<$Res> {
  factory _$ParkStatusEntryModelCopyWith(_ParkStatusEntryModel value, $Res Function(_ParkStatusEntryModel) _then) = __$ParkStatusEntryModelCopyWithImpl;
@override @useResult
$Res call({
 String status, DateTime updatedAt
});




}
/// @nodoc
class __$ParkStatusEntryModelCopyWithImpl<$Res>
    implements _$ParkStatusEntryModelCopyWith<$Res> {
  __$ParkStatusEntryModelCopyWithImpl(this._self, this._then);

  final _ParkStatusEntryModel _self;
  final $Res Function(_ParkStatusEntryModel) _then;

/// Create a copy of ParkStatusEntryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? updatedAt = null,}) {
  return _then(_ParkStatusEntryModel(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
