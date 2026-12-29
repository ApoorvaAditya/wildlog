// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'launch_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LaunchFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LaunchFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LaunchFailure()';
}


}

/// @nodoc
class $LaunchFailureCopyWith<$Res>  {
$LaunchFailureCopyWith(LaunchFailure _, $Res Function(LaunchFailure) __);
}


/// Adds pattern-matching-related methods to [LaunchFailure].
extension LaunchFailurePatterns on LaunchFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LaunchCannotOpen value)?  cannotOpen,TResult Function( LaunchFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LaunchCannotOpen() when cannotOpen != null:
return cannotOpen(_that);case LaunchFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LaunchCannotOpen value)  cannotOpen,required TResult Function( LaunchFailed value)  failed,}){
final _that = this;
switch (_that) {
case LaunchCannotOpen():
return cannotOpen(_that);case LaunchFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LaunchCannotOpen value)?  cannotOpen,TResult? Function( LaunchFailed value)?  failed,}){
final _that = this;
switch (_that) {
case LaunchCannotOpen() when cannotOpen != null:
return cannotOpen(_that);case LaunchFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  cannotOpen,TResult Function()?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LaunchCannotOpen() when cannotOpen != null:
return cannotOpen();case LaunchFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  cannotOpen,required TResult Function()  failed,}) {final _that = this;
switch (_that) {
case LaunchCannotOpen():
return cannotOpen();case LaunchFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  cannotOpen,TResult? Function()?  failed,}) {final _that = this;
switch (_that) {
case LaunchCannotOpen() when cannotOpen != null:
return cannotOpen();case LaunchFailed() when failed != null:
return failed();case _:
  return null;

}
}

}

/// @nodoc


class LaunchCannotOpen implements LaunchFailure {
  const LaunchCannotOpen();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LaunchCannotOpen);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LaunchFailure.cannotOpen()';
}


}




/// @nodoc


class LaunchFailed implements LaunchFailure {
  const LaunchFailed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LaunchFailed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LaunchFailure.failed()';
}


}




// dart format on
