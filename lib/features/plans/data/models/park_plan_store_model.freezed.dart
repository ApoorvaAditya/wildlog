// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_plan_store_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ParkPlanStoreModel {

 Map<String, Object?> get plans;
/// Create a copy of ParkPlanStoreModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkPlanStoreModelCopyWith<ParkPlanStoreModel> get copyWith => _$ParkPlanStoreModelCopyWithImpl<ParkPlanStoreModel>(this as ParkPlanStoreModel, _$identity);

  /// Serializes this ParkPlanStoreModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParkPlanStoreModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkPlanStoreModel&&const DeepCollectionEquality().equals(other.plans, _this.plans));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParkPlanStoreModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.plans));
}

@override
String toString() {
  final _this = this as ParkPlanStoreModel;
  return 'ParkPlanStoreModel(plans: ${_this.plans})';
}


}

/// @nodoc
abstract mixin class $ParkPlanStoreModelCopyWith<$Res>  {
  factory $ParkPlanStoreModelCopyWith(ParkPlanStoreModel value, $Res Function(ParkPlanStoreModel) _then) = _$ParkPlanStoreModelCopyWithImpl;
@useResult
$Res call({
 Map<String, Object?> plans
});




}
/// @nodoc
class _$ParkPlanStoreModelCopyWithImpl<$Res>
    implements $ParkPlanStoreModelCopyWith<$Res> {
  _$ParkPlanStoreModelCopyWithImpl(this._self, this._then);

  final ParkPlanStoreModel _self;
  final $Res Function(ParkPlanStoreModel) _then;

/// Create a copy of ParkPlanStoreModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? plans = null,}) {
  return _then(ParkPlanStoreModel(
plans: null == plans ? _self.plans : plans // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}

}


/// Adds pattern-matching-related methods to [ParkPlanStoreModel].
extension ParkPlanStoreModelPatterns on ParkPlanStoreModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkPlanStoreModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkPlanStoreModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkPlanStoreModel value)  $default,){
final _that = this;
switch (_that) {
case _ParkPlanStoreModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkPlanStoreModel value)?  $default,){
final _that = this;
switch (_that) {
case _ParkPlanStoreModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, Object?> plans)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkPlanStoreModel() when $default != null:
return $default(_that.plans);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, Object?> plans)  $default,) {final _that = this;
switch (_that) {
case _ParkPlanStoreModel():
return $default(_that.plans);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, Object?> plans)?  $default,) {final _that = this;
switch (_that) {
case _ParkPlanStoreModel() when $default != null:
return $default(_that.plans);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParkPlanStoreModel extends ParkPlanStoreModel {
  const _ParkPlanStoreModel({required  Map<String, Object?> plans}): _plans = plans,super._();
  factory _ParkPlanStoreModel.fromJson(Map<String, dynamic> json) => _$ParkPlanStoreModelFromJson(json);

 final  Map<String, Object?> _plans;
@override Map<String, Object?> get plans {
  if (_plans is EqualUnmodifiableMapView) return _plans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_plans);
}


/// Create a copy of ParkPlanStoreModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkPlanStoreModelCopyWith<_ParkPlanStoreModel> get copyWith => __$ParkPlanStoreModelCopyWithImpl<_ParkPlanStoreModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParkPlanStoreModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkPlanStoreModel&&const DeepCollectionEquality().equals(other.plans, _plans));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_plans));
}

@override
String toString() {
    return 'ParkPlanStoreModel(plans: $plans)';
}


}

/// @nodoc
abstract mixin class _$ParkPlanStoreModelCopyWith<$Res> implements $ParkPlanStoreModelCopyWith<$Res> {
  factory _$ParkPlanStoreModelCopyWith(_ParkPlanStoreModel value, $Res Function(_ParkPlanStoreModel) _then) = __$ParkPlanStoreModelCopyWithImpl;
@override @useResult
$Res call({
 Map<String, Object?> plans
});




}
/// @nodoc
class __$ParkPlanStoreModelCopyWithImpl<$Res>
    implements _$ParkPlanStoreModelCopyWith<$Res> {
  __$ParkPlanStoreModelCopyWithImpl(this._self, this._then);

  final _ParkPlanStoreModel _self;
  final $Res Function(_ParkPlanStoreModel) _then;

/// Create a copy of ParkPlanStoreModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? plans = null,}) {
  return _then(_ParkPlanStoreModel(
plans: null == plans ? _self._plans : plans // ignore: cast_nullable_to_non_nullable
as Map<String, Object?>,
  ));
}


}

// dart format on
