// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_lock_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppLockState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLockState()';
}


}

/// @nodoc
class $AppLockStateCopyWith<$Res>  {
$AppLockStateCopyWith(AppLockState _, $Res Function(AppLockState) __);
}


/// Adds pattern-matching-related methods to [AppLockState].
extension AppLockStatePatterns on AppLockState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AppLockDisabled value)?  disabled,TResult Function( AppLockUnlocked value)?  unlocked,TResult Function( AppLockLocked value)?  locked,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AppLockDisabled() when disabled != null:
return disabled(_that);case AppLockUnlocked() when unlocked != null:
return unlocked(_that);case AppLockLocked() when locked != null:
return locked(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AppLockDisabled value)  disabled,required TResult Function( AppLockUnlocked value)  unlocked,required TResult Function( AppLockLocked value)  locked,}){
final _that = this;
switch (_that) {
case AppLockDisabled():
return disabled(_that);case AppLockUnlocked():
return unlocked(_that);case AppLockLocked():
return locked(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AppLockDisabled value)?  disabled,TResult? Function( AppLockUnlocked value)?  unlocked,TResult? Function( AppLockLocked value)?  locked,}){
final _that = this;
switch (_that) {
case AppLockDisabled() when disabled != null:
return disabled(_that);case AppLockUnlocked() when unlocked != null:
return unlocked(_that);case AppLockLocked() when locked != null:
return locked(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  disabled,TResult Function()?  unlocked,TResult Function()?  locked,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AppLockDisabled() when disabled != null:
return disabled();case AppLockUnlocked() when unlocked != null:
return unlocked();case AppLockLocked() when locked != null:
return locked();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  disabled,required TResult Function()  unlocked,required TResult Function()  locked,}) {final _that = this;
switch (_that) {
case AppLockDisabled():
return disabled();case AppLockUnlocked():
return unlocked();case AppLockLocked():
return locked();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  disabled,TResult? Function()?  unlocked,TResult? Function()?  locked,}) {final _that = this;
switch (_that) {
case AppLockDisabled() when disabled != null:
return disabled();case AppLockUnlocked() when unlocked != null:
return unlocked();case AppLockLocked() when locked != null:
return locked();case _:
  return null;

}
}

}

/// @nodoc


class AppLockDisabled implements AppLockState {
  const AppLockDisabled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockDisabled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLockState.disabled()';
}


}




/// @nodoc


class AppLockUnlocked implements AppLockState {
  const AppLockUnlocked();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockUnlocked);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLockState.unlocked()';
}


}




/// @nodoc


class AppLockLocked implements AppLockState {
  const AppLockLocked();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockLocked);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppLockState.locked()';
}


}




// dart format on
