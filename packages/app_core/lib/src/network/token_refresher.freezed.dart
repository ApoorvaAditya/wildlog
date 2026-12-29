// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'token_refresher.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TokenRefreshFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TokenRefreshFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TokenRefreshFailure()';
}


}

/// @nodoc
class $TokenRefreshFailureCopyWith<$Res>  {
$TokenRefreshFailureCopyWith(TokenRefreshFailure _, $Res Function(TokenRefreshFailure) __);
}


/// Adds pattern-matching-related methods to [TokenRefreshFailure].
extension TokenRefreshFailurePatterns on TokenRefreshFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TokenRefreshUnsupported value)?  unsupported,TResult Function( TokenRefreshRejected value)?  rejected,TResult Function( TokenRefreshUnavailable value)?  unavailable,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TokenRefreshUnsupported() when unsupported != null:
return unsupported(_that);case TokenRefreshRejected() when rejected != null:
return rejected(_that);case TokenRefreshUnavailable() when unavailable != null:
return unavailable(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TokenRefreshUnsupported value)  unsupported,required TResult Function( TokenRefreshRejected value)  rejected,required TResult Function( TokenRefreshUnavailable value)  unavailable,}){
final _that = this;
switch (_that) {
case TokenRefreshUnsupported():
return unsupported(_that);case TokenRefreshRejected():
return rejected(_that);case TokenRefreshUnavailable():
return unavailable(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TokenRefreshUnsupported value)?  unsupported,TResult? Function( TokenRefreshRejected value)?  rejected,TResult? Function( TokenRefreshUnavailable value)?  unavailable,}){
final _that = this;
switch (_that) {
case TokenRefreshUnsupported() when unsupported != null:
return unsupported(_that);case TokenRefreshRejected() when rejected != null:
return rejected(_that);case TokenRefreshUnavailable() when unavailable != null:
return unavailable(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unsupported,TResult Function()?  rejected,TResult Function()?  unavailable,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TokenRefreshUnsupported() when unsupported != null:
return unsupported();case TokenRefreshRejected() when rejected != null:
return rejected();case TokenRefreshUnavailable() when unavailable != null:
return unavailable();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unsupported,required TResult Function()  rejected,required TResult Function()  unavailable,}) {final _that = this;
switch (_that) {
case TokenRefreshUnsupported():
return unsupported();case TokenRefreshRejected():
return rejected();case TokenRefreshUnavailable():
return unavailable();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unsupported,TResult? Function()?  rejected,TResult? Function()?  unavailable,}) {final _that = this;
switch (_that) {
case TokenRefreshUnsupported() when unsupported != null:
return unsupported();case TokenRefreshRejected() when rejected != null:
return rejected();case TokenRefreshUnavailable() when unavailable != null:
return unavailable();case _:
  return null;

}
}

}

/// @nodoc


class TokenRefreshUnsupported implements TokenRefreshFailure {
  const TokenRefreshUnsupported();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TokenRefreshUnsupported);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TokenRefreshFailure.unsupported()';
}


}




/// @nodoc


class TokenRefreshRejected implements TokenRefreshFailure {
  const TokenRefreshRejected();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TokenRefreshRejected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TokenRefreshFailure.rejected()';
}


}




/// @nodoc


class TokenRefreshUnavailable implements TokenRefreshFailure {
  const TokenRefreshUnavailable();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TokenRefreshUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TokenRefreshFailure.unavailable()';
}


}




// dart format on
