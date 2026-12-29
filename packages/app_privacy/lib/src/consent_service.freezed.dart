// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'consent_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConsentFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConsentFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ConsentFailure()';
}


}

/// @nodoc
class $ConsentFailureCopyWith<$Res>  {
$ConsentFailureCopyWith(ConsentFailure _, $Res Function(ConsentFailure) __);
}


/// Adds pattern-matching-related methods to [ConsentFailure].
extension ConsentFailurePatterns on ConsentFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ConsentNotInPolicy value)?  notInPolicy,TResult Function( ConsentStorageFailure value)?  storage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ConsentNotInPolicy() when notInPolicy != null:
return notInPolicy(_that);case ConsentStorageFailure() when storage != null:
return storage(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ConsentNotInPolicy value)  notInPolicy,required TResult Function( ConsentStorageFailure value)  storage,}){
final _that = this;
switch (_that) {
case ConsentNotInPolicy():
return notInPolicy(_that);case ConsentStorageFailure():
return storage(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ConsentNotInPolicy value)?  notInPolicy,TResult? Function( ConsentStorageFailure value)?  storage,}){
final _that = this;
switch (_that) {
case ConsentNotInPolicy() when notInPolicy != null:
return notInPolicy(_that);case ConsentStorageFailure() when storage != null:
return storage(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ConsentPurpose purpose)?  notInPolicy,TResult Function()?  storage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ConsentNotInPolicy() when notInPolicy != null:
return notInPolicy(_that.purpose);case ConsentStorageFailure() when storage != null:
return storage();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ConsentPurpose purpose)  notInPolicy,required TResult Function()  storage,}) {final _that = this;
switch (_that) {
case ConsentNotInPolicy():
return notInPolicy(_that.purpose);case ConsentStorageFailure():
return storage();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ConsentPurpose purpose)?  notInPolicy,TResult? Function()?  storage,}) {final _that = this;
switch (_that) {
case ConsentNotInPolicy() when notInPolicy != null:
return notInPolicy(_that.purpose);case ConsentStorageFailure() when storage != null:
return storage();case _:
  return null;

}
}

}

/// @nodoc


class ConsentNotInPolicy implements ConsentFailure {
  const ConsentNotInPolicy(this.purpose);
  

 final  ConsentPurpose purpose;

/// Create a copy of ConsentFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConsentNotInPolicyCopyWith<ConsentNotInPolicy> get copyWith => _$ConsentNotInPolicyCopyWithImpl<ConsentNotInPolicy>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConsentNotInPolicy&&(identical(other.purpose, purpose) || other.purpose == purpose));
}


@override
int get hashCode {
    return Object.hash(runtimeType,purpose);
}

@override
String toString() {
    return 'ConsentFailure.notInPolicy(purpose: $purpose)';
}


}

/// @nodoc
abstract mixin class $ConsentNotInPolicyCopyWith<$Res> implements $ConsentFailureCopyWith<$Res> {
  factory $ConsentNotInPolicyCopyWith(ConsentNotInPolicy value, $Res Function(ConsentNotInPolicy) _then) = _$ConsentNotInPolicyCopyWithImpl;
@useResult
$Res call({
 ConsentPurpose purpose
});




}
/// @nodoc
class _$ConsentNotInPolicyCopyWithImpl<$Res>
    implements $ConsentNotInPolicyCopyWith<$Res> {
  _$ConsentNotInPolicyCopyWithImpl(this._self, this._then);

  final ConsentNotInPolicy _self;
  final $Res Function(ConsentNotInPolicy) _then;

/// Create a copy of ConsentFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? purpose = null,}) {
  return _then(ConsentNotInPolicy(
null == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as ConsentPurpose,
  ));
}


}

/// @nodoc


class ConsentStorageFailure implements ConsentFailure {
  const ConsentStorageFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConsentStorageFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ConsentFailure.storage()';
}


}




// dart format on
