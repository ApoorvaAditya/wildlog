// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visit_store_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VisitStoreModel {

 Map<String, VisitModel> get visits;
/// Create a copy of VisitStoreModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitStoreModelCopyWith<VisitStoreModel> get copyWith => _$VisitStoreModelCopyWithImpl<VisitStoreModel>(this as VisitStoreModel, _$identity);

  /// Serializes this VisitStoreModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VisitStoreModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitStoreModel&&const DeepCollectionEquality().equals(other.visits, _this.visits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VisitStoreModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.visits));
}

@override
String toString() {
  final _this = this as VisitStoreModel;
  return 'VisitStoreModel(visits: ${_this.visits})';
}


}

/// @nodoc
abstract mixin class $VisitStoreModelCopyWith<$Res>  {
  factory $VisitStoreModelCopyWith(VisitStoreModel value, $Res Function(VisitStoreModel) _then) = _$VisitStoreModelCopyWithImpl;
@useResult
$Res call({
 Map<String, VisitModel> visits
});




}
/// @nodoc
class _$VisitStoreModelCopyWithImpl<$Res>
    implements $VisitStoreModelCopyWith<$Res> {
  _$VisitStoreModelCopyWithImpl(this._self, this._then);

  final VisitStoreModel _self;
  final $Res Function(VisitStoreModel) _then;

/// Create a copy of VisitStoreModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? visits = null,}) {
  return _then(VisitStoreModel(
visits: null == visits ? _self.visits : visits // ignore: cast_nullable_to_non_nullable
as Map<String, VisitModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [VisitStoreModel].
extension VisitStoreModelPatterns on VisitStoreModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VisitStoreModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VisitStoreModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VisitStoreModel value)  $default,){
final _that = this;
switch (_that) {
case _VisitStoreModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VisitStoreModel value)?  $default,){
final _that = this;
switch (_that) {
case _VisitStoreModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, VisitModel> visits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VisitStoreModel() when $default != null:
return $default(_that.visits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, VisitModel> visits)  $default,) {final _that = this;
switch (_that) {
case _VisitStoreModel():
return $default(_that.visits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, VisitModel> visits)?  $default,) {final _that = this;
switch (_that) {
case _VisitStoreModel() when $default != null:
return $default(_that.visits);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _VisitStoreModel extends VisitStoreModel {
  const _VisitStoreModel({required  Map<String, VisitModel> visits}): _visits = visits,super._();
  factory _VisitStoreModel.fromJson(Map<String, dynamic> json) => _$VisitStoreModelFromJson(json);

 final  Map<String, VisitModel> _visits;
@override Map<String, VisitModel> get visits {
  if (_visits is EqualUnmodifiableMapView) return _visits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_visits);
}


/// Create a copy of VisitStoreModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VisitStoreModelCopyWith<_VisitStoreModel> get copyWith => __$VisitStoreModelCopyWithImpl<_VisitStoreModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VisitStoreModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VisitStoreModel&&const DeepCollectionEquality().equals(other.visits, _visits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_visits));
}

@override
String toString() {
    return 'VisitStoreModel(visits: $visits)';
}


}

/// @nodoc
abstract mixin class _$VisitStoreModelCopyWith<$Res> implements $VisitStoreModelCopyWith<$Res> {
  factory _$VisitStoreModelCopyWith(_VisitStoreModel value, $Res Function(_VisitStoreModel) _then) = __$VisitStoreModelCopyWithImpl;
@override @useResult
$Res call({
 Map<String, VisitModel> visits
});




}
/// @nodoc
class __$VisitStoreModelCopyWithImpl<$Res>
    implements _$VisitStoreModelCopyWith<$Res> {
  __$VisitStoreModelCopyWithImpl(this._self, this._then);

  final _VisitStoreModel _self;
  final $Res Function(_VisitStoreModel) _then;

/// Create a copy of VisitStoreModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? visits = null,}) {
  return _then(_VisitStoreModel(
visits: null == visits ? _self._visits : visits // ignore: cast_nullable_to_non_nullable
as Map<String, VisitModel>,
  ));
}


}

// dart format on
