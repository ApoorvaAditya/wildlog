// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'biometric_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthReason {

 String get value;



@override
bool operator ==(Object other) {
  final _this = this as AuthReason;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthReason&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as AuthReason;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as AuthReason;
  return 'AuthReason(value: ${_this.value})';
}


}





/// @nodoc


class _AuthReason extends AuthReason {
  const _AuthReason(this.value): super._();
  

@override final  String value;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthReason&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'AuthReason._internal(value: $value)';
}


}




/// @nodoc
mixin _$AuthFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure()';
}


}

/// @nodoc
class $AuthFailureCopyWith<$Res>  {
$AuthFailureCopyWith(AuthFailure _, $Res Function(AuthFailure) __);
}


/// Adds pattern-matching-related methods to [AuthFailure].
extension AuthFailurePatterns on AuthFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AuthCancelled value)?  cancelled,TResult Function( AuthRejected value)?  rejected,TResult Function( AuthLockedOut value)?  lockedOut,TResult Function( AuthNotAvailable value)?  notAvailable,TResult Function( AuthFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AuthCancelled() when cancelled != null:
return cancelled(_that);case AuthRejected() when rejected != null:
return rejected(_that);case AuthLockedOut() when lockedOut != null:
return lockedOut(_that);case AuthNotAvailable() when notAvailable != null:
return notAvailable(_that);case AuthFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AuthCancelled value)  cancelled,required TResult Function( AuthRejected value)  rejected,required TResult Function( AuthLockedOut value)  lockedOut,required TResult Function( AuthNotAvailable value)  notAvailable,required TResult Function( AuthFailed value)  failed,}){
final _that = this;
switch (_that) {
case AuthCancelled():
return cancelled(_that);case AuthRejected():
return rejected(_that);case AuthLockedOut():
return lockedOut(_that);case AuthNotAvailable():
return notAvailable(_that);case AuthFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AuthCancelled value)?  cancelled,TResult? Function( AuthRejected value)?  rejected,TResult? Function( AuthLockedOut value)?  lockedOut,TResult? Function( AuthNotAvailable value)?  notAvailable,TResult? Function( AuthFailed value)?  failed,}){
final _that = this;
switch (_that) {
case AuthCancelled() when cancelled != null:
return cancelled(_that);case AuthRejected() when rejected != null:
return rejected(_that);case AuthLockedOut() when lockedOut != null:
return lockedOut(_that);case AuthNotAvailable() when notAvailable != null:
return notAvailable(_that);case AuthFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  cancelled,TResult Function()?  rejected,TResult Function()?  lockedOut,TResult Function()?  notAvailable,TResult Function()?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AuthCancelled() when cancelled != null:
return cancelled();case AuthRejected() when rejected != null:
return rejected();case AuthLockedOut() when lockedOut != null:
return lockedOut();case AuthNotAvailable() when notAvailable != null:
return notAvailable();case AuthFailed() when failed != null:
return failed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  cancelled,required TResult Function()  rejected,required TResult Function()  lockedOut,required TResult Function()  notAvailable,required TResult Function()  failed,}) {final _that = this;
switch (_that) {
case AuthCancelled():
return cancelled();case AuthRejected():
return rejected();case AuthLockedOut():
return lockedOut();case AuthNotAvailable():
return notAvailable();case AuthFailed():
return failed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  cancelled,TResult? Function()?  rejected,TResult? Function()?  lockedOut,TResult? Function()?  notAvailable,TResult? Function()?  failed,}) {final _that = this;
switch (_that) {
case AuthCancelled() when cancelled != null:
return cancelled();case AuthRejected() when rejected != null:
return rejected();case AuthLockedOut() when lockedOut != null:
return lockedOut();case AuthNotAvailable() when notAvailable != null:
return notAvailable();case AuthFailed() when failed != null:
return failed();case _:
  return null;

}
}

}

/// @nodoc


class AuthCancelled implements AuthFailure {
  const AuthCancelled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthCancelled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure.cancelled()';
}


}




/// @nodoc


class AuthRejected implements AuthFailure {
  const AuthRejected();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthRejected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure.rejected()';
}


}




/// @nodoc


class AuthLockedOut implements AuthFailure {
  const AuthLockedOut();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthLockedOut);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure.lockedOut()';
}


}




/// @nodoc


class AuthNotAvailable implements AuthFailure {
  const AuthNotAvailable();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthNotAvailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure.notAvailable()';
}


}




/// @nodoc


class AuthFailed implements AuthFailure {
  const AuthFailed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthFailed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthFailure.failed()';
}


}




// dart format on
