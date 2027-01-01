// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ranking_store_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RankingStoreModel {

 Map<String, RankingModel> get rankings;
/// Create a copy of RankingStoreModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RankingStoreModelCopyWith<RankingStoreModel> get copyWith => _$RankingStoreModelCopyWithImpl<RankingStoreModel>(this as RankingStoreModel, _$identity);

  /// Serializes this RankingStoreModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RankingStoreModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingStoreModel&&const DeepCollectionEquality().equals(other.rankings, _this.rankings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RankingStoreModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.rankings));
}

@override
String toString() {
  final _this = this as RankingStoreModel;
  return 'RankingStoreModel(rankings: ${_this.rankings})';
}


}

/// @nodoc
abstract mixin class $RankingStoreModelCopyWith<$Res>  {
  factory $RankingStoreModelCopyWith(RankingStoreModel value, $Res Function(RankingStoreModel) _then) = _$RankingStoreModelCopyWithImpl;
@useResult
$Res call({
 Map<String, RankingModel> rankings
});




}
/// @nodoc
class _$RankingStoreModelCopyWithImpl<$Res>
    implements $RankingStoreModelCopyWith<$Res> {
  _$RankingStoreModelCopyWithImpl(this._self, this._then);

  final RankingStoreModel _self;
  final $Res Function(RankingStoreModel) _then;

/// Create a copy of RankingStoreModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rankings = null,}) {
  return _then(RankingStoreModel(
rankings: null == rankings ? _self.rankings : rankings // ignore: cast_nullable_to_non_nullable
as Map<String, RankingModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [RankingStoreModel].
extension RankingStoreModelPatterns on RankingStoreModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RankingStoreModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RankingStoreModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RankingStoreModel value)  $default,){
final _that = this;
switch (_that) {
case _RankingStoreModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RankingStoreModel value)?  $default,){
final _that = this;
switch (_that) {
case _RankingStoreModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, RankingModel> rankings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RankingStoreModel() when $default != null:
return $default(_that.rankings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, RankingModel> rankings)  $default,) {final _that = this;
switch (_that) {
case _RankingStoreModel():
return $default(_that.rankings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, RankingModel> rankings)?  $default,) {final _that = this;
switch (_that) {
case _RankingStoreModel() when $default != null:
return $default(_that.rankings);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _RankingStoreModel extends RankingStoreModel {
  const _RankingStoreModel({required  Map<String, RankingModel> rankings}): _rankings = rankings,super._();
  factory _RankingStoreModel.fromJson(Map<String, dynamic> json) => _$RankingStoreModelFromJson(json);

 final  Map<String, RankingModel> _rankings;
@override Map<String, RankingModel> get rankings {
  if (_rankings is EqualUnmodifiableMapView) return _rankings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_rankings);
}


/// Create a copy of RankingStoreModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RankingStoreModelCopyWith<_RankingStoreModel> get copyWith => __$RankingStoreModelCopyWithImpl<_RankingStoreModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RankingStoreModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RankingStoreModel&&const DeepCollectionEquality().equals(other.rankings, _rankings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_rankings));
}

@override
String toString() {
    return 'RankingStoreModel(rankings: $rankings)';
}


}

/// @nodoc
abstract mixin class _$RankingStoreModelCopyWith<$Res> implements $RankingStoreModelCopyWith<$Res> {
  factory _$RankingStoreModelCopyWith(_RankingStoreModel value, $Res Function(_RankingStoreModel) _then) = __$RankingStoreModelCopyWithImpl;
@override @useResult
$Res call({
 Map<String, RankingModel> rankings
});




}
/// @nodoc
class __$RankingStoreModelCopyWithImpl<$Res>
    implements _$RankingStoreModelCopyWith<$Res> {
  __$RankingStoreModelCopyWithImpl(this._self, this._then);

  final _RankingStoreModel _self;
  final $Res Function(_RankingStoreModel) _then;

/// Create a copy of RankingStoreModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rankings = null,}) {
  return _then(_RankingStoreModel(
rankings: null == rankings ? _self._rankings : rankings // ignore: cast_nullable_to_non_nullable
as Map<String, RankingModel>,
  ));
}


}


/// @nodoc
mixin _$RankingModel {

 List<String> get parkIds; DateTime get updatedAt;
/// Create a copy of RankingModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RankingModelCopyWith<RankingModel> get copyWith => _$RankingModelCopyWithImpl<RankingModel>(this as RankingModel, _$identity);

  /// Serializes this RankingModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RankingModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingModel&&const DeepCollectionEquality().equals(other.parkIds, _this.parkIds)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RankingModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.parkIds),_this.updatedAt);
}

@override
String toString() {
  final _this = this as RankingModel;
  return 'RankingModel(parkIds: ${_this.parkIds}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $RankingModelCopyWith<$Res>  {
  factory $RankingModelCopyWith(RankingModel value, $Res Function(RankingModel) _then) = _$RankingModelCopyWithImpl;
@useResult
$Res call({
 List<String> parkIds, DateTime updatedAt
});




}
/// @nodoc
class _$RankingModelCopyWithImpl<$Res>
    implements $RankingModelCopyWith<$Res> {
  _$RankingModelCopyWithImpl(this._self, this._then);

  final RankingModel _self;
  final $Res Function(RankingModel) _then;

/// Create a copy of RankingModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? parkIds = null,Object? updatedAt = null,}) {
  return _then(RankingModel(
parkIds: null == parkIds ? _self.parkIds : parkIds // ignore: cast_nullable_to_non_nullable
as List<String>,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [RankingModel].
extension RankingModelPatterns on RankingModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RankingModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RankingModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RankingModel value)  $default,){
final _that = this;
switch (_that) {
case _RankingModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RankingModel value)?  $default,){
final _that = this;
switch (_that) {
case _RankingModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> parkIds,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RankingModel() when $default != null:
return $default(_that.parkIds,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> parkIds,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _RankingModel():
return $default(_that.parkIds,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> parkIds,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _RankingModel() when $default != null:
return $default(_that.parkIds,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RankingModel extends RankingModel {
  const _RankingModel({required  List<String> parkIds, required this.updatedAt}): _parkIds = parkIds,super._();
  factory _RankingModel.fromJson(Map<String, dynamic> json) => _$RankingModelFromJson(json);

 final  List<String> _parkIds;
@override List<String> get parkIds {
  if (_parkIds is EqualUnmodifiableListView) return _parkIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parkIds);
}

@override final  DateTime updatedAt;

/// Create a copy of RankingModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RankingModelCopyWith<_RankingModel> get copyWith => __$RankingModelCopyWithImpl<_RankingModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RankingModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RankingModel&&const DeepCollectionEquality().equals(other.parkIds, _parkIds)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_parkIds),updatedAt);
}

@override
String toString() {
    return 'RankingModel(parkIds: $parkIds, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$RankingModelCopyWith<$Res> implements $RankingModelCopyWith<$Res> {
  factory _$RankingModelCopyWith(_RankingModel value, $Res Function(_RankingModel) _then) = __$RankingModelCopyWithImpl;
@override @useResult
$Res call({
 List<String> parkIds, DateTime updatedAt
});




}
/// @nodoc
class __$RankingModelCopyWithImpl<$Res>
    implements _$RankingModelCopyWith<$Res> {
  __$RankingModelCopyWithImpl(this._self, this._then);

  final _RankingModel _self;
  final $Res Function(_RankingModel) _then;

/// Create a copy of RankingModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? parkIds = null,Object? updatedAt = null,}) {
  return _then(_RankingModel(
parkIds: null == parkIds ? _self._parkIds : parkIds // ignore: cast_nullable_to_non_nullable
as List<String>,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
