// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'park_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ParkFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ParkFailure()';
}


}

/// @nodoc
class $ParkFailureCopyWith<$Res>  {
$ParkFailureCopyWith(ParkFailure _, $Res Function(ParkFailure) __);
}


/// Adds pattern-matching-related methods to [ParkFailure].
extension ParkFailurePatterns on ParkFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ParkCatalogUnavailable value)?  catalogUnavailable,TResult Function( ParkCatalogCorrupted value)?  catalogCorrupted,TResult Function( ParkStorageFailure value)?  storage,TResult Function( ParkCorruptedProgress value)?  corruptedProgress,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ParkCatalogUnavailable() when catalogUnavailable != null:
return catalogUnavailable(_that);case ParkCatalogCorrupted() when catalogCorrupted != null:
return catalogCorrupted(_that);case ParkStorageFailure() when storage != null:
return storage(_that);case ParkCorruptedProgress() when corruptedProgress != null:
return corruptedProgress(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ParkCatalogUnavailable value)  catalogUnavailable,required TResult Function( ParkCatalogCorrupted value)  catalogCorrupted,required TResult Function( ParkStorageFailure value)  storage,required TResult Function( ParkCorruptedProgress value)  corruptedProgress,}){
final _that = this;
switch (_that) {
case ParkCatalogUnavailable():
return catalogUnavailable(_that);case ParkCatalogCorrupted():
return catalogCorrupted(_that);case ParkStorageFailure():
return storage(_that);case ParkCorruptedProgress():
return corruptedProgress(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ParkCatalogUnavailable value)?  catalogUnavailable,TResult? Function( ParkCatalogCorrupted value)?  catalogCorrupted,TResult? Function( ParkStorageFailure value)?  storage,TResult? Function( ParkCorruptedProgress value)?  corruptedProgress,}){
final _that = this;
switch (_that) {
case ParkCatalogUnavailable() when catalogUnavailable != null:
return catalogUnavailable(_that);case ParkCatalogCorrupted() when catalogCorrupted != null:
return catalogCorrupted(_that);case ParkStorageFailure() when storage != null:
return storage(_that);case ParkCorruptedProgress() when corruptedProgress != null:
return corruptedProgress(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  catalogUnavailable,TResult Function()?  catalogCorrupted,TResult Function()?  storage,TResult Function()?  corruptedProgress,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ParkCatalogUnavailable() when catalogUnavailable != null:
return catalogUnavailable();case ParkCatalogCorrupted() when catalogCorrupted != null:
return catalogCorrupted();case ParkStorageFailure() when storage != null:
return storage();case ParkCorruptedProgress() when corruptedProgress != null:
return corruptedProgress();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  catalogUnavailable,required TResult Function()  catalogCorrupted,required TResult Function()  storage,required TResult Function()  corruptedProgress,}) {final _that = this;
switch (_that) {
case ParkCatalogUnavailable():
return catalogUnavailable();case ParkCatalogCorrupted():
return catalogCorrupted();case ParkStorageFailure():
return storage();case ParkCorruptedProgress():
return corruptedProgress();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  catalogUnavailable,TResult? Function()?  catalogCorrupted,TResult? Function()?  storage,TResult? Function()?  corruptedProgress,}) {final _that = this;
switch (_that) {
case ParkCatalogUnavailable() when catalogUnavailable != null:
return catalogUnavailable();case ParkCatalogCorrupted() when catalogCorrupted != null:
return catalogCorrupted();case ParkStorageFailure() when storage != null:
return storage();case ParkCorruptedProgress() when corruptedProgress != null:
return corruptedProgress();case _:
  return null;

}
}

}

/// @nodoc


class ParkCatalogUnavailable implements ParkFailure {
  const ParkCatalogUnavailable();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkCatalogUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ParkFailure.catalogUnavailable()';
}


}




/// @nodoc


class ParkCatalogCorrupted implements ParkFailure {
  const ParkCatalogCorrupted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkCatalogCorrupted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ParkFailure.catalogCorrupted()';
}


}




/// @nodoc


class ParkStorageFailure implements ParkFailure {
  const ParkStorageFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkStorageFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ParkFailure.storage()';
}


}




/// @nodoc


class ParkCorruptedProgress implements ParkFailure {
  const ParkCorruptedProgress();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ParkCorruptedProgress);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ParkFailure.corruptedProgress()';
}


}




// dart format on
