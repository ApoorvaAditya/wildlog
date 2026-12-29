// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'consent.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConsentStatus {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConsentStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ConsentStatus()';
}


}

/// @nodoc
class $ConsentStatusCopyWith<$Res>  {
$ConsentStatusCopyWith(ConsentStatus _, $Res Function(ConsentStatus) __);
}


/// Adds pattern-matching-related methods to [ConsentStatus].
extension ConsentStatusPatterns on ConsentStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ConsentNotAsked value)?  notAsked,TResult Function( ConsentGranted value)?  granted,TResult Function( ConsentDenied value)?  denied,TResult Function( ConsentOutdated value)?  outdated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ConsentNotAsked() when notAsked != null:
return notAsked(_that);case ConsentGranted() when granted != null:
return granted(_that);case ConsentDenied() when denied != null:
return denied(_that);case ConsentOutdated() when outdated != null:
return outdated(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ConsentNotAsked value)  notAsked,required TResult Function( ConsentGranted value)  granted,required TResult Function( ConsentDenied value)  denied,required TResult Function( ConsentOutdated value)  outdated,}){
final _that = this;
switch (_that) {
case ConsentNotAsked():
return notAsked(_that);case ConsentGranted():
return granted(_that);case ConsentDenied():
return denied(_that);case ConsentOutdated():
return outdated(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ConsentNotAsked value)?  notAsked,TResult? Function( ConsentGranted value)?  granted,TResult? Function( ConsentDenied value)?  denied,TResult? Function( ConsentOutdated value)?  outdated,}){
final _that = this;
switch (_that) {
case ConsentNotAsked() when notAsked != null:
return notAsked(_that);case ConsentGranted() when granted != null:
return granted(_that);case ConsentDenied() when denied != null:
return denied(_that);case ConsentOutdated() when outdated != null:
return outdated(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  notAsked,TResult Function( DateTime at)?  granted,TResult Function( DateTime at)?  denied,TResult Function()?  outdated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ConsentNotAsked() when notAsked != null:
return notAsked();case ConsentGranted() when granted != null:
return granted(_that.at);case ConsentDenied() when denied != null:
return denied(_that.at);case ConsentOutdated() when outdated != null:
return outdated();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  notAsked,required TResult Function( DateTime at)  granted,required TResult Function( DateTime at)  denied,required TResult Function()  outdated,}) {final _that = this;
switch (_that) {
case ConsentNotAsked():
return notAsked();case ConsentGranted():
return granted(_that.at);case ConsentDenied():
return denied(_that.at);case ConsentOutdated():
return outdated();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  notAsked,TResult? Function( DateTime at)?  granted,TResult? Function( DateTime at)?  denied,TResult? Function()?  outdated,}) {final _that = this;
switch (_that) {
case ConsentNotAsked() when notAsked != null:
return notAsked();case ConsentGranted() when granted != null:
return granted(_that.at);case ConsentDenied() when denied != null:
return denied(_that.at);case ConsentOutdated() when outdated != null:
return outdated();case _:
  return null;

}
}

}

/// @nodoc


class ConsentNotAsked implements ConsentStatus {
  const ConsentNotAsked();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConsentNotAsked);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ConsentStatus.notAsked()';
}


}




/// @nodoc


class ConsentGranted implements ConsentStatus {
  const ConsentGranted(this.at);
  

 final  DateTime at;

/// Create a copy of ConsentStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConsentGrantedCopyWith<ConsentGranted> get copyWith => _$ConsentGrantedCopyWithImpl<ConsentGranted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConsentGranted&&(identical(other.at, at) || other.at == at));
}


@override
int get hashCode {
    return Object.hash(runtimeType,at);
}

@override
String toString() {
    return 'ConsentStatus.granted(at: $at)';
}


}

/// @nodoc
abstract mixin class $ConsentGrantedCopyWith<$Res> implements $ConsentStatusCopyWith<$Res> {
  factory $ConsentGrantedCopyWith(ConsentGranted value, $Res Function(ConsentGranted) _then) = _$ConsentGrantedCopyWithImpl;
@useResult
$Res call({
 DateTime at
});




}
/// @nodoc
class _$ConsentGrantedCopyWithImpl<$Res>
    implements $ConsentGrantedCopyWith<$Res> {
  _$ConsentGrantedCopyWithImpl(this._self, this._then);

  final ConsentGranted _self;
  final $Res Function(ConsentGranted) _then;

/// Create a copy of ConsentStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? at = null,}) {
  return _then(ConsentGranted(
null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class ConsentDenied implements ConsentStatus {
  const ConsentDenied(this.at);
  

 final  DateTime at;

/// Create a copy of ConsentStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConsentDeniedCopyWith<ConsentDenied> get copyWith => _$ConsentDeniedCopyWithImpl<ConsentDenied>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConsentDenied&&(identical(other.at, at) || other.at == at));
}


@override
int get hashCode {
    return Object.hash(runtimeType,at);
}

@override
String toString() {
    return 'ConsentStatus.denied(at: $at)';
}


}

/// @nodoc
abstract mixin class $ConsentDeniedCopyWith<$Res> implements $ConsentStatusCopyWith<$Res> {
  factory $ConsentDeniedCopyWith(ConsentDenied value, $Res Function(ConsentDenied) _then) = _$ConsentDeniedCopyWithImpl;
@useResult
$Res call({
 DateTime at
});




}
/// @nodoc
class _$ConsentDeniedCopyWithImpl<$Res>
    implements $ConsentDeniedCopyWith<$Res> {
  _$ConsentDeniedCopyWithImpl(this._self, this._then);

  final ConsentDenied _self;
  final $Res Function(ConsentDenied) _then;

/// Create a copy of ConsentStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? at = null,}) {
  return _then(ConsentDenied(
null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class ConsentOutdated implements ConsentStatus {
  const ConsentOutdated();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConsentOutdated);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ConsentStatus.outdated()';
}


}




/// @nodoc
mixin _$ConsentPolicy {

 NonEmptyList<ConsentPurpose> get purposes; int get version;



@override
bool operator ==(Object other) {
  final _this = this as ConsentPolicy;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConsentPolicy&&(identical(other.purposes, _this.purposes) || other.purposes == _this.purposes)&&(identical(other.version, _this.version) || other.version == _this.version));
}


@override
int get hashCode {
  final _this = this as ConsentPolicy;
  return Object.hash(runtimeType,_this.purposes,_this.version);
}

@override
String toString() {
  final _this = this as ConsentPolicy;
  return 'ConsentPolicy(purposes: ${_this.purposes}, version: ${_this.version})';
}


}





/// @nodoc


class _ConsentPolicy extends ConsentPolicy {
  const _ConsentPolicy(this.purposes, this.version): super._();
  

@override final  NonEmptyList<ConsentPurpose> purposes;
@override final  int version;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConsentPolicy&&(identical(other.purposes, purposes) || other.purposes == purposes)&&(identical(other.version, version) || other.version == version));
}


@override
int get hashCode {
    return Object.hash(runtimeType,purposes,version);
}

@override
String toString() {
    return 'ConsentPolicy._internal(purposes: $purposes, version: $version)';
}


}




/// @nodoc
mixin _$ConsentSnapshot {

 Map<ConsentPurpose, ConsentStatus> get statuses;



@override
bool operator ==(Object other) {
  final _this = this as ConsentSnapshot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConsentSnapshot&&const DeepCollectionEquality().equals(other.statuses, _this.statuses));
}


@override
int get hashCode {
  final _this = this as ConsentSnapshot;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.statuses));
}

@override
String toString() {
  final _this = this as ConsentSnapshot;
  return 'ConsentSnapshot(statuses: ${_this.statuses})';
}


}





/// @nodoc


class _ConsentSnapshot extends ConsentSnapshot {
  const _ConsentSnapshot( Map<ConsentPurpose, ConsentStatus> statuses): _statuses = statuses,super._();
  

 final  Map<ConsentPurpose, ConsentStatus> _statuses;
@override Map<ConsentPurpose, ConsentStatus> get statuses {
  if (_statuses is EqualUnmodifiableMapView) return _statuses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_statuses);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConsentSnapshot&&const DeepCollectionEquality().equals(other.statuses, _statuses));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_statuses));
}

@override
String toString() {
    return 'ConsentSnapshot._internal(statuses: $statuses)';
}


}




// dart format on
