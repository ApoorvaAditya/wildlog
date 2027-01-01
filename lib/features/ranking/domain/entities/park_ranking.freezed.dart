// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_ranking.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ParkRanking {

 RankingOrder get order; DateTime get updatedAt;
/// Create a copy of ParkRanking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParkRankingCopyWith<ParkRanking> get copyWith => _$ParkRankingCopyWithImpl<ParkRanking>(this as ParkRanking, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ParkRanking;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkRanking&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as ParkRanking;
  return Object.hash(runtimeType,_this.order,_this.updatedAt);
}

@override
String toString() {
  final _this = this as ParkRanking;
  return 'ParkRanking(order: ${_this.order}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ParkRankingCopyWith<$Res>  {
  factory $ParkRankingCopyWith(ParkRanking value, $Res Function(ParkRanking) _then) = _$ParkRankingCopyWithImpl;
@useResult
$Res call({
 RankingOrder order, DateTime updatedAt
});




}
/// @nodoc
class _$ParkRankingCopyWithImpl<$Res>
    implements $ParkRankingCopyWith<$Res> {
  _$ParkRankingCopyWithImpl(this._self, this._then);

  final ParkRanking _self;
  final $Res Function(ParkRanking) _then;

/// Create a copy of ParkRanking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? order = null,Object? updatedAt = null,}) {
  return _then(ParkRanking(
order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as RankingOrder,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ParkRanking].
extension ParkRankingPatterns on ParkRanking {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParkRanking value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParkRanking() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParkRanking value)  $default,){
final _that = this;
switch (_that) {
case _ParkRanking():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParkRanking value)?  $default,){
final _that = this;
switch (_that) {
case _ParkRanking() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RankingOrder order,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParkRanking() when $default != null:
return $default(_that.order,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RankingOrder order,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ParkRanking():
return $default(_that.order,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RankingOrder order,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ParkRanking() when $default != null:
return $default(_that.order,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _ParkRanking implements ParkRanking {
  const _ParkRanking({required this.order, required this.updatedAt});
  

@override final  RankingOrder order;
@override final  DateTime updatedAt;

/// Create a copy of ParkRanking
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParkRankingCopyWith<_ParkRanking> get copyWith => __$ParkRankingCopyWithImpl<_ParkRanking>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParkRanking&&(identical(other.order, order) || other.order == order)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,order,updatedAt);
}

@override
String toString() {
    return 'ParkRanking(order: $order, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ParkRankingCopyWith<$Res> implements $ParkRankingCopyWith<$Res> {
  factory _$ParkRankingCopyWith(_ParkRanking value, $Res Function(_ParkRanking) _then) = __$ParkRankingCopyWithImpl;
@override @useResult
$Res call({
 RankingOrder order, DateTime updatedAt
});




}
/// @nodoc
class __$ParkRankingCopyWithImpl<$Res>
    implements _$ParkRankingCopyWith<$Res> {
  __$ParkRankingCopyWithImpl(this._self, this._then);

  final _ParkRanking _self;
  final $Res Function(_ParkRanking) _then;

/// Create a copy of ParkRanking
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? order = null,Object? updatedAt = null,}) {
  return _then(_ParkRanking(
order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as RankingOrder,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
