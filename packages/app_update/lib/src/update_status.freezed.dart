// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UpdateStatus {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UpdateStatus()';
}


}

/// @nodoc
class $UpdateStatusCopyWith<$Res>  {
$UpdateStatusCopyWith(UpdateStatus _, $Res Function(UpdateStatus) __);
}


/// Adds pattern-matching-related methods to [UpdateStatus].
extension UpdateStatusPatterns on UpdateStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( UpToDate value)?  upToDate,TResult Function( UpdateAvailable value)?  available,TResult Function( UpdateRequired value)?  required,TResult Function( UpdateUnknown value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case UpToDate() when upToDate != null:
return upToDate(_that);case UpdateAvailable() when available != null:
return available(_that);case UpdateRequired() when required != null:
return required(_that);case UpdateUnknown() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( UpToDate value)  upToDate,required TResult Function( UpdateAvailable value)  available,required TResult Function( UpdateRequired value)  required,required TResult Function( UpdateUnknown value)  unknown,}){
final _that = this;
switch (_that) {
case UpToDate():
return upToDate(_that);case UpdateAvailable():
return available(_that);case UpdateRequired():
return required(_that);case UpdateUnknown():
return unknown(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( UpToDate value)?  upToDate,TResult? Function( UpdateAvailable value)?  available,TResult? Function( UpdateRequired value)?  required,TResult? Function( UpdateUnknown value)?  unknown,}){
final _that = this;
switch (_that) {
case UpToDate() when upToDate != null:
return upToDate(_that);case UpdateAvailable() when available != null:
return available(_that);case UpdateRequired() when required != null:
return required(_that);case UpdateUnknown() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  upToDate,TResult Function( AppVersion latest)?  available,TResult Function( Option<AppVersion> latest)?  required,TResult Function()?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case UpToDate() when upToDate != null:
return upToDate();case UpdateAvailable() when available != null:
return available(_that.latest);case UpdateRequired() when required != null:
return required(_that.latest);case UpdateUnknown() when unknown != null:
return unknown();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  upToDate,required TResult Function( AppVersion latest)  available,required TResult Function( Option<AppVersion> latest)  required,required TResult Function()  unknown,}) {final _that = this;
switch (_that) {
case UpToDate():
return upToDate();case UpdateAvailable():
return available(_that.latest);case UpdateRequired():
return required(_that.latest);case UpdateUnknown():
return unknown();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  upToDate,TResult? Function( AppVersion latest)?  available,TResult? Function( Option<AppVersion> latest)?  required,TResult? Function()?  unknown,}) {final _that = this;
switch (_that) {
case UpToDate() when upToDate != null:
return upToDate();case UpdateAvailable() when available != null:
return available(_that.latest);case UpdateRequired() when required != null:
return required(_that.latest);case UpdateUnknown() when unknown != null:
return unknown();case _:
  return null;

}
}

}

/// @nodoc


class UpToDate implements UpdateStatus {
  const UpToDate();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UpToDate);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UpdateStatus.upToDate()';
}


}




/// @nodoc


class UpdateAvailable implements UpdateStatus {
  const UpdateAvailable(this.latest);
  

 final  AppVersion latest;

/// Create a copy of UpdateStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateAvailableCopyWith<UpdateAvailable> get copyWith => _$UpdateAvailableCopyWithImpl<UpdateAvailable>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateAvailable&&(identical(other.latest, latest) || other.latest == latest));
}


@override
int get hashCode {
    return Object.hash(runtimeType,latest);
}

@override
String toString() {
    return 'UpdateStatus.available(latest: $latest)';
}


}

/// @nodoc
abstract mixin class $UpdateAvailableCopyWith<$Res> implements $UpdateStatusCopyWith<$Res> {
  factory $UpdateAvailableCopyWith(UpdateAvailable value, $Res Function(UpdateAvailable) _then) = _$UpdateAvailableCopyWithImpl;
@useResult
$Res call({
 AppVersion latest
});




}
/// @nodoc
class _$UpdateAvailableCopyWithImpl<$Res>
    implements $UpdateAvailableCopyWith<$Res> {
  _$UpdateAvailableCopyWithImpl(this._self, this._then);

  final UpdateAvailable _self;
  final $Res Function(UpdateAvailable) _then;

/// Create a copy of UpdateStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? latest = null,}) {
  return _then(UpdateAvailable(
null == latest ? _self.latest : latest // ignore: cast_nullable_to_non_nullable
as AppVersion,
  ));
}


}

/// @nodoc


class UpdateRequired implements UpdateStatus {
  const UpdateRequired(this.latest);
  

 final  Option<AppVersion> latest;

/// Create a copy of UpdateStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateRequiredCopyWith<UpdateRequired> get copyWith => _$UpdateRequiredCopyWithImpl<UpdateRequired>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateRequired&&(identical(other.latest, latest) || other.latest == latest));
}


@override
int get hashCode {
    return Object.hash(runtimeType,latest);
}

@override
String toString() {
    return 'UpdateStatus.required(latest: $latest)';
}


}

/// @nodoc
abstract mixin class $UpdateRequiredCopyWith<$Res> implements $UpdateStatusCopyWith<$Res> {
  factory $UpdateRequiredCopyWith(UpdateRequired value, $Res Function(UpdateRequired) _then) = _$UpdateRequiredCopyWithImpl;
@useResult
$Res call({
 Option<AppVersion> latest
});




}
/// @nodoc
class _$UpdateRequiredCopyWithImpl<$Res>
    implements $UpdateRequiredCopyWith<$Res> {
  _$UpdateRequiredCopyWithImpl(this._self, this._then);

  final UpdateRequired _self;
  final $Res Function(UpdateRequired) _then;

/// Create a copy of UpdateStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? latest = null,}) {
  return _then(UpdateRequired(
null == latest ? _self.latest : latest // ignore: cast_nullable_to_non_nullable
as Option<AppVersion>,
  ));
}


}

/// @nodoc


class UpdateUnknown implements UpdateStatus {
  const UpdateUnknown();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateUnknown);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UpdateStatus.unknown()';
}


}




// dart format on
