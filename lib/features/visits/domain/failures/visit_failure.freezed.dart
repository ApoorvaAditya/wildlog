// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visit_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VisitFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisitFailure()';
}


}

/// @nodoc
class $VisitFailureCopyWith<$Res>  {
$VisitFailureCopyWith(VisitFailure _, $Res Function(VisitFailure) __);
}


/// Adds pattern-matching-related methods to [VisitFailure].
extension VisitFailurePatterns on VisitFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( VisitStorageFailure value)?  storage,TResult Function( VisitCorruptedData value)?  corruptedData,TResult Function( VisitNotFound value)?  notFound,required TResult orElse(),}){
final _that = this;
switch (_that) {
case VisitStorageFailure() when storage != null:
return storage(_that);case VisitCorruptedData() when corruptedData != null:
return corruptedData(_that);case VisitNotFound() when notFound != null:
return notFound(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( VisitStorageFailure value)  storage,required TResult Function( VisitCorruptedData value)  corruptedData,required TResult Function( VisitNotFound value)  notFound,}){
final _that = this;
switch (_that) {
case VisitStorageFailure():
return storage(_that);case VisitCorruptedData():
return corruptedData(_that);case VisitNotFound():
return notFound(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( VisitStorageFailure value)?  storage,TResult? Function( VisitCorruptedData value)?  corruptedData,TResult? Function( VisitNotFound value)?  notFound,}){
final _that = this;
switch (_that) {
case VisitStorageFailure() when storage != null:
return storage(_that);case VisitCorruptedData() when corruptedData != null:
return corruptedData(_that);case VisitNotFound() when notFound != null:
return notFound(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  storage,TResult Function()?  corruptedData,TResult Function()?  notFound,required TResult orElse(),}) {final _that = this;
switch (_that) {
case VisitStorageFailure() when storage != null:
return storage();case VisitCorruptedData() when corruptedData != null:
return corruptedData();case VisitNotFound() when notFound != null:
return notFound();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  storage,required TResult Function()  corruptedData,required TResult Function()  notFound,}) {final _that = this;
switch (_that) {
case VisitStorageFailure():
return storage();case VisitCorruptedData():
return corruptedData();case VisitNotFound():
return notFound();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  storage,TResult? Function()?  corruptedData,TResult? Function()?  notFound,}) {final _that = this;
switch (_that) {
case VisitStorageFailure() when storage != null:
return storage();case VisitCorruptedData() when corruptedData != null:
return corruptedData();case VisitNotFound() when notFound != null:
return notFound();case _:
  return null;

}
}

}

/// @nodoc


class VisitStorageFailure implements VisitFailure {
  const VisitStorageFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitStorageFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisitFailure.storage()';
}


}




/// @nodoc


class VisitCorruptedData implements VisitFailure {
  const VisitCorruptedData();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitCorruptedData);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisitFailure.corruptedData()';
}


}




/// @nodoc


class VisitNotFound implements VisitFailure {
  const VisitNotFound();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitNotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisitFailure.notFound()';
}


}




// dart format on
