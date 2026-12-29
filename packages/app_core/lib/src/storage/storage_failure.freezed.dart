// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storage_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StorageFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StorageFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StorageFailure()';
}


}

/// @nodoc
class $StorageFailureCopyWith<$Res>  {
$StorageFailureCopyWith(StorageFailure _, $Res Function(StorageFailure) __);
}


/// Adds pattern-matching-related methods to [StorageFailure].
extension StorageFailurePatterns on StorageFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StorageUnavailable value)?  unavailable,TResult Function( StorageCorrupted value)?  corrupted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StorageUnavailable() when unavailable != null:
return unavailable(_that);case StorageCorrupted() when corrupted != null:
return corrupted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StorageUnavailable value)  unavailable,required TResult Function( StorageCorrupted value)  corrupted,}){
final _that = this;
switch (_that) {
case StorageUnavailable():
return unavailable(_that);case StorageCorrupted():
return corrupted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StorageUnavailable value)?  unavailable,TResult? Function( StorageCorrupted value)?  corrupted,}){
final _that = this;
switch (_that) {
case StorageUnavailable() when unavailable != null:
return unavailable(_that);case StorageCorrupted() when corrupted != null:
return corrupted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unavailable,TResult Function()?  corrupted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StorageUnavailable() when unavailable != null:
return unavailable();case StorageCorrupted() when corrupted != null:
return corrupted();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unavailable,required TResult Function()  corrupted,}) {final _that = this;
switch (_that) {
case StorageUnavailable():
return unavailable();case StorageCorrupted():
return corrupted();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unavailable,TResult? Function()?  corrupted,}) {final _that = this;
switch (_that) {
case StorageUnavailable() when unavailable != null:
return unavailable();case StorageCorrupted() when corrupted != null:
return corrupted();case _:
  return null;

}
}

}

/// @nodoc


class StorageUnavailable implements StorageFailure {
  const StorageUnavailable();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StorageUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StorageFailure.unavailable()';
}


}




/// @nodoc


class StorageCorrupted implements StorageFailure {
  const StorageCorrupted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StorageCorrupted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StorageFailure.corrupted()';
}


}




/// @nodoc
mixin _$StorageMigrationFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StorageMigrationFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StorageMigrationFailure()';
}


}

/// @nodoc
class $StorageMigrationFailureCopyWith<$Res>  {
$StorageMigrationFailureCopyWith(StorageMigrationFailure _, $Res Function(StorageMigrationFailure) __);
}


/// Adds pattern-matching-related methods to [StorageMigrationFailure].
extension StorageMigrationFailurePatterns on StorageMigrationFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( UnsupportedStorageVersion value)?  unsupportedVersion,TResult Function( InvalidStorageVersion value)?  invalidVersion,TResult Function( MigrationStorageFailure value)?  storage,required TResult orElse(),}){
final _that = this;
switch (_that) {
case UnsupportedStorageVersion() when unsupportedVersion != null:
return unsupportedVersion(_that);case InvalidStorageVersion() when invalidVersion != null:
return invalidVersion(_that);case MigrationStorageFailure() when storage != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( UnsupportedStorageVersion value)  unsupportedVersion,required TResult Function( InvalidStorageVersion value)  invalidVersion,required TResult Function( MigrationStorageFailure value)  storage,}){
final _that = this;
switch (_that) {
case UnsupportedStorageVersion():
return unsupportedVersion(_that);case InvalidStorageVersion():
return invalidVersion(_that);case MigrationStorageFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( UnsupportedStorageVersion value)?  unsupportedVersion,TResult? Function( InvalidStorageVersion value)?  invalidVersion,TResult? Function( MigrationStorageFailure value)?  storage,}){
final _that = this;
switch (_that) {
case UnsupportedStorageVersion() when unsupportedVersion != null:
return unsupportedVersion(_that);case InvalidStorageVersion() when invalidVersion != null:
return invalidVersion(_that);case MigrationStorageFailure() when storage != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int found,  int known)?  unsupportedVersion,TResult Function( String raw)?  invalidVersion,TResult Function( StorageFailure failure)?  storage,required TResult orElse(),}) {final _that = this;
switch (_that) {
case UnsupportedStorageVersion() when unsupportedVersion != null:
return unsupportedVersion(_that.found,_that.known);case InvalidStorageVersion() when invalidVersion != null:
return invalidVersion(_that.raw);case MigrationStorageFailure() when storage != null:
return storage(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int found,  int known)  unsupportedVersion,required TResult Function( String raw)  invalidVersion,required TResult Function( StorageFailure failure)  storage,}) {final _that = this;
switch (_that) {
case UnsupportedStorageVersion():
return unsupportedVersion(_that.found,_that.known);case InvalidStorageVersion():
return invalidVersion(_that.raw);case MigrationStorageFailure():
return storage(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int found,  int known)?  unsupportedVersion,TResult? Function( String raw)?  invalidVersion,TResult? Function( StorageFailure failure)?  storage,}) {final _that = this;
switch (_that) {
case UnsupportedStorageVersion() when unsupportedVersion != null:
return unsupportedVersion(_that.found,_that.known);case InvalidStorageVersion() when invalidVersion != null:
return invalidVersion(_that.raw);case MigrationStorageFailure() when storage != null:
return storage(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class UnsupportedStorageVersion implements StorageMigrationFailure {
  const UnsupportedStorageVersion({required this.found, required this.known});
  

 final  int found;
 final  int known;

/// Create a copy of StorageMigrationFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnsupportedStorageVersionCopyWith<UnsupportedStorageVersion> get copyWith => _$UnsupportedStorageVersionCopyWithImpl<UnsupportedStorageVersion>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UnsupportedStorageVersion&&(identical(other.found, found) || other.found == found)&&(identical(other.known, known) || other.known == known));
}


@override
int get hashCode {
    return Object.hash(runtimeType,found,known);
}

@override
String toString() {
    return 'StorageMigrationFailure.unsupportedVersion(found: $found, known: $known)';
}


}

/// @nodoc
abstract mixin class $UnsupportedStorageVersionCopyWith<$Res> implements $StorageMigrationFailureCopyWith<$Res> {
  factory $UnsupportedStorageVersionCopyWith(UnsupportedStorageVersion value, $Res Function(UnsupportedStorageVersion) _then) = _$UnsupportedStorageVersionCopyWithImpl;
@useResult
$Res call({
 int found, int known
});




}
/// @nodoc
class _$UnsupportedStorageVersionCopyWithImpl<$Res>
    implements $UnsupportedStorageVersionCopyWith<$Res> {
  _$UnsupportedStorageVersionCopyWithImpl(this._self, this._then);

  final UnsupportedStorageVersion _self;
  final $Res Function(UnsupportedStorageVersion) _then;

/// Create a copy of StorageMigrationFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? found = null,Object? known = null,}) {
  return _then(UnsupportedStorageVersion(
found: null == found ? _self.found : found // ignore: cast_nullable_to_non_nullable
as int,known: null == known ? _self.known : known // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class InvalidStorageVersion implements StorageMigrationFailure {
  const InvalidStorageVersion(this.raw);
  

 final  String raw;

/// Create a copy of StorageMigrationFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvalidStorageVersionCopyWith<InvalidStorageVersion> get copyWith => _$InvalidStorageVersionCopyWithImpl<InvalidStorageVersion>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InvalidStorageVersion&&(identical(other.raw, raw) || other.raw == raw));
}


@override
int get hashCode {
    return Object.hash(runtimeType,raw);
}

@override
String toString() {
    return 'StorageMigrationFailure.invalidVersion(raw: $raw)';
}


}

/// @nodoc
abstract mixin class $InvalidStorageVersionCopyWith<$Res> implements $StorageMigrationFailureCopyWith<$Res> {
  factory $InvalidStorageVersionCopyWith(InvalidStorageVersion value, $Res Function(InvalidStorageVersion) _then) = _$InvalidStorageVersionCopyWithImpl;
@useResult
$Res call({
 String raw
});




}
/// @nodoc
class _$InvalidStorageVersionCopyWithImpl<$Res>
    implements $InvalidStorageVersionCopyWith<$Res> {
  _$InvalidStorageVersionCopyWithImpl(this._self, this._then);

  final InvalidStorageVersion _self;
  final $Res Function(InvalidStorageVersion) _then;

/// Create a copy of StorageMigrationFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? raw = null,}) {
  return _then(InvalidStorageVersion(
null == raw ? _self.raw : raw // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MigrationStorageFailure implements StorageMigrationFailure {
  const MigrationStorageFailure(this.failure);
  

 final  StorageFailure failure;

/// Create a copy of StorageMigrationFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MigrationStorageFailureCopyWith<MigrationStorageFailure> get copyWith => _$MigrationStorageFailureCopyWithImpl<MigrationStorageFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MigrationStorageFailure&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'StorageMigrationFailure.storage(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $MigrationStorageFailureCopyWith<$Res> implements $StorageMigrationFailureCopyWith<$Res> {
  factory $MigrationStorageFailureCopyWith(MigrationStorageFailure value, $Res Function(MigrationStorageFailure) _then) = _$MigrationStorageFailureCopyWithImpl;
@useResult
$Res call({
 StorageFailure failure
});


$StorageFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$MigrationStorageFailureCopyWithImpl<$Res>
    implements $MigrationStorageFailureCopyWith<$Res> {
  _$MigrationStorageFailureCopyWithImpl(this._self, this._then);

  final MigrationStorageFailure _self;
  final $Res Function(MigrationStorageFailure) _then;

/// Create a copy of StorageMigrationFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(MigrationStorageFailure(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as StorageFailure,
  ));
}

/// Create a copy of StorageMigrationFailure
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StorageFailureCopyWith<$Res> get failure {
  
  return $StorageFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
