// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account_deletion.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeletionConfirmation {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeletionConfirmation);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeletionConfirmation()';
}


}





/// @nodoc


class _DeletionConfirmation extends DeletionConfirmation {
  const _DeletionConfirmation(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeletionConfirmation);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeletionConfirmation._internal()';
}


}




/// @nodoc
mixin _$DeletionFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeletionFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeletionFailure()';
}


}

/// @nodoc
class $DeletionFailureCopyWith<$Res>  {
$DeletionFailureCopyWith(DeletionFailure _, $Res Function(DeletionFailure) __);
}


/// Adds pattern-matching-related methods to [DeletionFailure].
extension DeletionFailurePatterns on DeletionFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DeletionUnavailable value)?  unavailable,TResult Function( DeletionReauthenticationRequired value)?  reauthenticationRequired,TResult Function( DeletionFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DeletionUnavailable() when unavailable != null:
return unavailable(_that);case DeletionReauthenticationRequired() when reauthenticationRequired != null:
return reauthenticationRequired(_that);case DeletionFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DeletionUnavailable value)  unavailable,required TResult Function( DeletionReauthenticationRequired value)  reauthenticationRequired,required TResult Function( DeletionFailed value)  failed,}){
final _that = this;
switch (_that) {
case DeletionUnavailable():
return unavailable(_that);case DeletionReauthenticationRequired():
return reauthenticationRequired(_that);case DeletionFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DeletionUnavailable value)?  unavailable,TResult? Function( DeletionReauthenticationRequired value)?  reauthenticationRequired,TResult? Function( DeletionFailed value)?  failed,}){
final _that = this;
switch (_that) {
case DeletionUnavailable() when unavailable != null:
return unavailable(_that);case DeletionReauthenticationRequired() when reauthenticationRequired != null:
return reauthenticationRequired(_that);case DeletionFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unavailable,TResult Function()?  reauthenticationRequired,TResult Function()?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DeletionUnavailable() when unavailable != null:
return unavailable();case DeletionReauthenticationRequired() when reauthenticationRequired != null:
return reauthenticationRequired();case DeletionFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unavailable,required TResult Function()  reauthenticationRequired,required TResult Function()  failed,}) {final _that = this;
switch (_that) {
case DeletionUnavailable():
return unavailable();case DeletionReauthenticationRequired():
return reauthenticationRequired();case DeletionFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unavailable,TResult? Function()?  reauthenticationRequired,TResult? Function()?  failed,}) {final _that = this;
switch (_that) {
case DeletionUnavailable() when unavailable != null:
return unavailable();case DeletionReauthenticationRequired() when reauthenticationRequired != null:
return reauthenticationRequired();case DeletionFailed() when failed != null:
return failed();case _:
  return null;

}
}

}

/// @nodoc


class DeletionUnavailable implements DeletionFailure {
  const DeletionUnavailable();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeletionUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeletionFailure.unavailable()';
}


}




/// @nodoc


class DeletionReauthenticationRequired implements DeletionFailure {
  const DeletionReauthenticationRequired();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeletionReauthenticationRequired);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeletionFailure.reauthenticationRequired()';
}


}




/// @nodoc


class DeletionFailed implements DeletionFailure {
  const DeletionFailed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeletionFailed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeletionFailure.failed()';
}


}




// dart format on
