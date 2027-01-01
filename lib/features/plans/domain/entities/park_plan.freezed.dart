// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ParkPlan {

 VisitNotes get text; DateTime get updatedAt;
/// Create a copy of ParkPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkPlanCopyWith<ParkPlan> get copyWith => _$ParkPlanCopyWithImpl<ParkPlan>(this as ParkPlan, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ParkPlan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkPlan&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as ParkPlan;
  return Object.hash(runtimeType,_this.text,_this.updatedAt);
}

@override
String toString() {
  final _this = this as ParkPlan;
  return 'ParkPlan(text: ${_this.text}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ParkPlanCopyWith<$Res>  {
  factory $ParkPlanCopyWith(ParkPlan value, $Res Function(ParkPlan) _then) = _$ParkPlanCopyWithImpl;
@useResult
$Res call({
 VisitNotes text, DateTime updatedAt
});




}
/// @nodoc
class _$ParkPlanCopyWithImpl<$Res>
    implements $ParkPlanCopyWith<$Res> {
  _$ParkPlanCopyWithImpl(this._self, this._then);

  final ParkPlan _self;
  final $Res Function(ParkPlan) _then;

/// Create a copy of ParkPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? updatedAt = null,}) {
  return _then(ParkPlan(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as VisitNotes,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ParkPlan].
extension ParkPlanPatterns on ParkPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkPlan value)  $default,){
final _that = this;
switch (_that) {
case _ParkPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkPlan value)?  $default,){
final _that = this;
switch (_that) {
case _ParkPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( VisitNotes text,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkPlan() when $default != null:
return $default(_that.text,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( VisitNotes text,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ParkPlan():
return $default(_that.text,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( VisitNotes text,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ParkPlan() when $default != null:
return $default(_that.text,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _ParkPlan implements ParkPlan {
  const _ParkPlan({required this.text, required this.updatedAt});
  

@override final  VisitNotes text;
@override final  DateTime updatedAt;

/// Create a copy of ParkPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkPlanCopyWith<_ParkPlan> get copyWith => __$ParkPlanCopyWithImpl<_ParkPlan>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkPlan&&(identical(other.text, text) || other.text == text)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text,updatedAt);
}

@override
String toString() {
    return 'ParkPlan(text: $text, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ParkPlanCopyWith<$Res> implements $ParkPlanCopyWith<$Res> {
  factory _$ParkPlanCopyWith(_ParkPlan value, $Res Function(_ParkPlan) _then) = __$ParkPlanCopyWithImpl;
@override @useResult
$Res call({
 VisitNotes text, DateTime updatedAt
});




}
/// @nodoc
class __$ParkPlanCopyWithImpl<$Res>
    implements _$ParkPlanCopyWith<$Res> {
  __$ParkPlanCopyWithImpl(this._self, this._then);

  final _ParkPlan _self;
  final $Res Function(_ParkPlan) _then;

/// Create a copy of ParkPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? updatedAt = null,}) {
  return _then(_ParkPlan(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as VisitNotes,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$ParkPlans {

 Map<ParkId, ParkPlan> get byPark;
/// Create a copy of ParkPlans
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkPlansCopyWith<ParkPlans> get copyWith => _$ParkPlansCopyWithImpl<ParkPlans>(this as ParkPlans, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ParkPlans;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkPlans&&const DeepCollectionEquality().equals(other.byPark, _this.byPark));
}


@override
int get hashCode {
  final _this = this as ParkPlans;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.byPark));
}

@override
String toString() {
  final _this = this as ParkPlans;
  return 'ParkPlans(byPark: ${_this.byPark})';
}


}

/// @nodoc
abstract mixin class $ParkPlansCopyWith<$Res>  {
  factory $ParkPlansCopyWith(ParkPlans value, $Res Function(ParkPlans) _then) = _$ParkPlansCopyWithImpl;
@useResult
$Res call({
 Map<ParkId, ParkPlan> byPark
});




}
/// @nodoc
class _$ParkPlansCopyWithImpl<$Res>
    implements $ParkPlansCopyWith<$Res> {
  _$ParkPlansCopyWithImpl(this._self, this._then);

  final ParkPlans _self;
  final $Res Function(ParkPlans) _then;

/// Create a copy of ParkPlans
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? byPark = null,}) {
  return _then(ParkPlans(
byPark: null == byPark ? _self.byPark : byPark // ignore: cast_nullable_to_non_nullable
as Map<ParkId, ParkPlan>,
  ));
}

}


/// Adds pattern-matching-related methods to [ParkPlans].
extension ParkPlansPatterns on ParkPlans {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkPlans value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkPlans() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkPlans value)  $default,){
final _that = this;
switch (_that) {
case _ParkPlans():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkPlans value)?  $default,){
final _that = this;
switch (_that) {
case _ParkPlans() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<ParkId, ParkPlan> byPark)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkPlans() when $default != null:
return $default(_that.byPark);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<ParkId, ParkPlan> byPark)  $default,) {final _that = this;
switch (_that) {
case _ParkPlans():
return $default(_that.byPark);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<ParkId, ParkPlan> byPark)?  $default,) {final _that = this;
switch (_that) {
case _ParkPlans() when $default != null:
return $default(_that.byPark);case _:
  return null;

}
}

}

/// @nodoc


class _ParkPlans extends ParkPlans {
  const _ParkPlans({required  Map<ParkId, ParkPlan> byPark}): _byPark = byPark,super._();
  

 final  Map<ParkId, ParkPlan> _byPark;
@override Map<ParkId, ParkPlan> get byPark {
  if (_byPark is EqualUnmodifiableMapView) return _byPark;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_byPark);
}


/// Create a copy of ParkPlans
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkPlansCopyWith<_ParkPlans> get copyWith => __$ParkPlansCopyWithImpl<_ParkPlans>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkPlans&&const DeepCollectionEquality().equals(other.byPark, _byPark));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_byPark));
}

@override
String toString() {
    return 'ParkPlans(byPark: $byPark)';
}


}

/// @nodoc
abstract mixin class _$ParkPlansCopyWith<$Res> implements $ParkPlansCopyWith<$Res> {
  factory _$ParkPlansCopyWith(_ParkPlans value, $Res Function(_ParkPlans) _then) = __$ParkPlansCopyWithImpl;
@override @useResult
$Res call({
 Map<ParkId, ParkPlan> byPark
});




}
/// @nodoc
class __$ParkPlansCopyWithImpl<$Res>
    implements _$ParkPlansCopyWith<$Res> {
  __$ParkPlansCopyWithImpl(this._self, this._then);

  final _ParkPlans _self;
  final $Res Function(_ParkPlans) _then;

/// Create a copy of ParkPlans
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? byPark = null,}) {
  return _then(_ParkPlans(
byPark: null == byPark ? _self._byPark : byPark // ignore: cast_nullable_to_non_nullable
as Map<ParkId, ParkPlan>,
  ));
}


}

// dart format on
