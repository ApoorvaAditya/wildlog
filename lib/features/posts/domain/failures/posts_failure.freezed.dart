// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'posts_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PostsFailure {

 NetworkFailure get failure;
/// Create a copy of PostsFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostsFailureCopyWith<PostsFailure> get copyWith => _$PostsFailureCopyWithImpl<PostsFailure>(this as PostsFailure, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PostsFailure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostsFailure&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as PostsFailure;
  return Object.hash(runtimeType,_this.failure);
}

@override
String toString() {
  final _this = this as PostsFailure;
  return 'PostsFailure(failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $PostsFailureCopyWith<$Res>  {
  factory $PostsFailureCopyWith(PostsFailure value, $Res Function(PostsFailure) _then) = _$PostsFailureCopyWithImpl;
@useResult
$Res call({
 NetworkFailure failure
});


$NetworkFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$PostsFailureCopyWithImpl<$Res>
    implements $PostsFailureCopyWith<$Res> {
  _$PostsFailureCopyWithImpl(this._self, this._then);

  final PostsFailure _self;
  final $Res Function(PostsFailure) _then;

/// Create a copy of PostsFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? failure = null,}) {
  return _then(PostsFailure.network(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NetworkFailure,
  ));
}
/// Create a copy of PostsFailure
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NetworkFailureCopyWith<$Res> get failure {
  
  return $NetworkFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}


/// Adds pattern-matching-related methods to [PostsFailure].
extension PostsFailurePatterns on PostsFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PostsNetworkFailure value)?  network,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PostsNetworkFailure() when network != null:
return network(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PostsNetworkFailure value)  network,}){
final _that = this;
switch (_that) {
case PostsNetworkFailure():
return network(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PostsNetworkFailure value)?  network,}){
final _that = this;
switch (_that) {
case PostsNetworkFailure() when network != null:
return network(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( NetworkFailure failure)?  network,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PostsNetworkFailure() when network != null:
return network(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( NetworkFailure failure)  network,}) {final _that = this;
switch (_that) {
case PostsNetworkFailure():
return network(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( NetworkFailure failure)?  network,}) {final _that = this;
switch (_that) {
case PostsNetworkFailure() when network != null:
return network(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class PostsNetworkFailure implements PostsFailure {
  const PostsNetworkFailure(this.failure);
  

@override final  NetworkFailure failure;

/// Create a copy of PostsFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostsNetworkFailureCopyWith<PostsNetworkFailure> get copyWith => _$PostsNetworkFailureCopyWithImpl<PostsNetworkFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PostsNetworkFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'PostsFailure.network(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $PostsNetworkFailureCopyWith<$Res> implements $PostsFailureCopyWith<$Res> {
  factory $PostsNetworkFailureCopyWith(PostsNetworkFailure value, $Res Function(PostsNetworkFailure) _then) = _$PostsNetworkFailureCopyWithImpl;
@override @useResult
$Res call({
 NetworkFailure failure
});


@override $NetworkFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$PostsNetworkFailureCopyWithImpl<$Res>
    implements $PostsNetworkFailureCopyWith<$Res> {
  _$PostsNetworkFailureCopyWithImpl(this._self, this._then);

  final PostsNetworkFailure _self;
  final $Res Function(PostsNetworkFailure) _then;

/// Create a copy of PostsFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(PostsNetworkFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as NetworkFailure,
  ));
}

/// Create a copy of PostsFailure
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NetworkFailureCopyWith<$Res> get failure {
  
  return $NetworkFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
