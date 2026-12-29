// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ad_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdUnitId {

 String get value;



@override
bool operator ==(Object other) {
  final _this = this as AdUnitId;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdUnitId&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as AdUnitId;
  return Object.hash(runtimeType,_this.value);
}

@override
String toString() {
  final _this = this as AdUnitId;
  return 'AdUnitId(value: ${_this.value})';
}


}





/// @nodoc


class _AdUnitId extends AdUnitId {
  const _AdUnitId(this.value): super._();
  

@override final  String value;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdUnitId&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value);
}

@override
String toString() {
    return 'AdUnitId._internal(value: $value)';
}


}




/// @nodoc
mixin _$AdUnits {

 Map<AdFormat, AdUnitId> get android; Map<AdFormat, AdUnitId> get ios;



@override
bool operator ==(Object other) {
  final _this = this as AdUnits;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdUnits&&const DeepCollectionEquality().equals(other.android, _this.android)&&const DeepCollectionEquality().equals(other.ios, _this.ios));
}


@override
int get hashCode {
  final _this = this as AdUnits;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.android),const DeepCollectionEquality().hash(_this.ios));
}

@override
String toString() {
  final _this = this as AdUnits;
  return 'AdUnits(android: ${_this.android}, ios: ${_this.ios})';
}


}





/// @nodoc


class _AdUnits extends AdUnits {
  const _AdUnits( Map<AdFormat, AdUnitId> android,  Map<AdFormat, AdUnitId> ios): _android = android,_ios = ios,super._();
  

 final  Map<AdFormat, AdUnitId> _android;
@override Map<AdFormat, AdUnitId> get android {
  if (_android is EqualUnmodifiableMapView) return _android;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_android);
}

 final  Map<AdFormat, AdUnitId> _ios;
@override Map<AdFormat, AdUnitId> get ios {
  if (_ios is EqualUnmodifiableMapView) return _ios;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_ios);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdUnits&&const DeepCollectionEquality().equals(other.android, _android)&&const DeepCollectionEquality().equals(other.ios, _ios));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_android),const DeepCollectionEquality().hash(_ios));
}

@override
String toString() {
    return 'AdUnits._internal(android: $android, ios: $ios)';
}


}




/// @nodoc
mixin _$AdSettings {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdSettings);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdSettings()';
}


}

/// @nodoc
class $AdSettingsCopyWith<$Res>  {
$AdSettingsCopyWith(AdSettings _, $Res Function(AdSettings) __);
}


/// Adds pattern-matching-related methods to [AdSettings].
extension AdSettingsPatterns on AdSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AdSettingsGeneral value)?  general,TResult Function( AdSettingsUnderAge value)?  underAgeOfConsent,TResult Function( AdSettingsChildDirected value)?  childDirected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AdSettingsGeneral() when general != null:
return general(_that);case AdSettingsUnderAge() when underAgeOfConsent != null:
return underAgeOfConsent(_that);case AdSettingsChildDirected() when childDirected != null:
return childDirected(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AdSettingsGeneral value)  general,required TResult Function( AdSettingsUnderAge value)  underAgeOfConsent,required TResult Function( AdSettingsChildDirected value)  childDirected,}){
final _that = this;
switch (_that) {
case AdSettingsGeneral():
return general(_that);case AdSettingsUnderAge():
return underAgeOfConsent(_that);case AdSettingsChildDirected():
return childDirected(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AdSettingsGeneral value)?  general,TResult? Function( AdSettingsUnderAge value)?  underAgeOfConsent,TResult? Function( AdSettingsChildDirected value)?  childDirected,}){
final _that = this;
switch (_that) {
case AdSettingsGeneral() when general != null:
return general(_that);case AdSettingsUnderAge() when underAgeOfConsent != null:
return underAgeOfConsent(_that);case AdSettingsChildDirected() when childDirected != null:
return childDirected(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AdPersonalization personalization,  AdContentRating maxRating)?  general,TResult Function()?  underAgeOfConsent,TResult Function()?  childDirected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AdSettingsGeneral() when general != null:
return general(_that.personalization,_that.maxRating);case AdSettingsUnderAge() when underAgeOfConsent != null:
return underAgeOfConsent();case AdSettingsChildDirected() when childDirected != null:
return childDirected();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AdPersonalization personalization,  AdContentRating maxRating)  general,required TResult Function()  underAgeOfConsent,required TResult Function()  childDirected,}) {final _that = this;
switch (_that) {
case AdSettingsGeneral():
return general(_that.personalization,_that.maxRating);case AdSettingsUnderAge():
return underAgeOfConsent();case AdSettingsChildDirected():
return childDirected();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AdPersonalization personalization,  AdContentRating maxRating)?  general,TResult? Function()?  underAgeOfConsent,TResult? Function()?  childDirected,}) {final _that = this;
switch (_that) {
case AdSettingsGeneral() when general != null:
return general(_that.personalization,_that.maxRating);case AdSettingsUnderAge() when underAgeOfConsent != null:
return underAgeOfConsent();case AdSettingsChildDirected() when childDirected != null:
return childDirected();case _:
  return null;

}
}

}

/// @nodoc


class AdSettingsGeneral implements AdSettings {
  const AdSettingsGeneral({required this.personalization, required this.maxRating});
  

 final  AdPersonalization personalization;
 final  AdContentRating maxRating;

/// Create a copy of AdSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdSettingsGeneralCopyWith<AdSettingsGeneral> get copyWith => _$AdSettingsGeneralCopyWithImpl<AdSettingsGeneral>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdSettingsGeneral&&(identical(other.personalization, personalization) || other.personalization == personalization)&&(identical(other.maxRating, maxRating) || other.maxRating == maxRating));
}


@override
int get hashCode {
    return Object.hash(runtimeType,personalization,maxRating);
}

@override
String toString() {
    return 'AdSettings.general(personalization: $personalization, maxRating: $maxRating)';
}


}

/// @nodoc
abstract mixin class $AdSettingsGeneralCopyWith<$Res> implements $AdSettingsCopyWith<$Res> {
  factory $AdSettingsGeneralCopyWith(AdSettingsGeneral value, $Res Function(AdSettingsGeneral) _then) = _$AdSettingsGeneralCopyWithImpl;
@useResult
$Res call({
 AdPersonalization personalization, AdContentRating maxRating
});




}
/// @nodoc
class _$AdSettingsGeneralCopyWithImpl<$Res>
    implements $AdSettingsGeneralCopyWith<$Res> {
  _$AdSettingsGeneralCopyWithImpl(this._self, this._then);

  final AdSettingsGeneral _self;
  final $Res Function(AdSettingsGeneral) _then;

/// Create a copy of AdSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? personalization = null,Object? maxRating = null,}) {
  return _then(AdSettingsGeneral(
personalization: null == personalization ? _self.personalization : personalization // ignore: cast_nullable_to_non_nullable
as AdPersonalization,maxRating: null == maxRating ? _self.maxRating : maxRating // ignore: cast_nullable_to_non_nullable
as AdContentRating,
  ));
}


}

/// @nodoc


class AdSettingsUnderAge implements AdSettings {
  const AdSettingsUnderAge();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdSettingsUnderAge);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdSettings.underAgeOfConsent()';
}


}




/// @nodoc


class AdSettingsChildDirected implements AdSettings {
  const AdSettingsChildDirected();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdSettingsChildDirected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdSettings.childDirected()';
}


}




/// @nodoc
mixin _$AdPolicy {

 Duration get minGap;



@override
bool operator ==(Object other) {
  final _this = this as AdPolicy;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdPolicy&&(identical(other.minGap, _this.minGap) || other.minGap == _this.minGap));
}


@override
int get hashCode {
  final _this = this as AdPolicy;
  return Object.hash(runtimeType,_this.minGap);
}

@override
String toString() {
  final _this = this as AdPolicy;
  return 'AdPolicy(minGap: ${_this.minGap})';
}


}





/// @nodoc


class _AdPolicy extends AdPolicy {
  const _AdPolicy(this.minGap): super._();
  

@override final  Duration minGap;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdPolicy&&(identical(other.minGap, minGap) || other.minGap == minGap));
}


@override
int get hashCode {
    return Object.hash(runtimeType,minGap);
}

@override
String toString() {
    return 'AdPolicy._internal(minGap: $minGap)';
}


}




/// @nodoc
mixin _$AdPermission {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdPermission);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdPermission()';
}


}

/// @nodoc
class $AdPermissionCopyWith<$Res>  {
$AdPermissionCopyWith(AdPermission _, $Res Function(AdPermission) __);
}


/// Adds pattern-matching-related methods to [AdPermission].
extension AdPermissionPatterns on AdPermission {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AdAllowed value)?  allowed,TResult Function( AdBlocked value)?  blocked,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AdAllowed() when allowed != null:
return allowed(_that);case AdBlocked() when blocked != null:
return blocked(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AdAllowed value)  allowed,required TResult Function( AdBlocked value)  blocked,}){
final _that = this;
switch (_that) {
case AdAllowed():
return allowed(_that);case AdBlocked():
return blocked(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AdAllowed value)?  allowed,TResult? Function( AdBlocked value)?  blocked,}){
final _that = this;
switch (_that) {
case AdAllowed() when allowed != null:
return allowed(_that);case AdBlocked() when blocked != null:
return blocked(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AdUnitId unit,  bool nonPersonalized)?  allowed,TResult Function( AdSkipReason reason)?  blocked,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AdAllowed() when allowed != null:
return allowed(_that.unit,_that.nonPersonalized);case AdBlocked() when blocked != null:
return blocked(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AdUnitId unit,  bool nonPersonalized)  allowed,required TResult Function( AdSkipReason reason)  blocked,}) {final _that = this;
switch (_that) {
case AdAllowed():
return allowed(_that.unit,_that.nonPersonalized);case AdBlocked():
return blocked(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AdUnitId unit,  bool nonPersonalized)?  allowed,TResult? Function( AdSkipReason reason)?  blocked,}) {final _that = this;
switch (_that) {
case AdAllowed() when allowed != null:
return allowed(_that.unit,_that.nonPersonalized);case AdBlocked() when blocked != null:
return blocked(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class AdAllowed implements AdPermission {
  const AdAllowed({required this.unit, required this.nonPersonalized});
  

 final  AdUnitId unit;
 final  bool nonPersonalized;

/// Create a copy of AdPermission
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdAllowedCopyWith<AdAllowed> get copyWith => _$AdAllowedCopyWithImpl<AdAllowed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdAllowed&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.nonPersonalized, nonPersonalized) || other.nonPersonalized == nonPersonalized));
}


@override
int get hashCode {
    return Object.hash(runtimeType,unit,nonPersonalized);
}

@override
String toString() {
    return 'AdPermission.allowed(unit: $unit, nonPersonalized: $nonPersonalized)';
}


}

/// @nodoc
abstract mixin class $AdAllowedCopyWith<$Res> implements $AdPermissionCopyWith<$Res> {
  factory $AdAllowedCopyWith(AdAllowed value, $Res Function(AdAllowed) _then) = _$AdAllowedCopyWithImpl;
@useResult
$Res call({
 AdUnitId unit, bool nonPersonalized
});




}
/// @nodoc
class _$AdAllowedCopyWithImpl<$Res>
    implements $AdAllowedCopyWith<$Res> {
  _$AdAllowedCopyWithImpl(this._self, this._then);

  final AdAllowed _self;
  final $Res Function(AdAllowed) _then;

/// Create a copy of AdPermission
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? unit = null,Object? nonPersonalized = null,}) {
  return _then(AdAllowed(
unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as AdUnitId,nonPersonalized: null == nonPersonalized ? _self.nonPersonalized : nonPersonalized // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class AdBlocked implements AdPermission {
  const AdBlocked(this.reason);
  

 final  AdSkipReason reason;

/// Create a copy of AdPermission
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdBlockedCopyWith<AdBlocked> get copyWith => _$AdBlockedCopyWithImpl<AdBlocked>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdBlocked&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'AdPermission.blocked(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $AdBlockedCopyWith<$Res> implements $AdPermissionCopyWith<$Res> {
  factory $AdBlockedCopyWith(AdBlocked value, $Res Function(AdBlocked) _then) = _$AdBlockedCopyWithImpl;
@useResult
$Res call({
 AdSkipReason reason
});




}
/// @nodoc
class _$AdBlockedCopyWithImpl<$Res>
    implements $AdBlockedCopyWith<$Res> {
  _$AdBlockedCopyWithImpl(this._self, this._then);

  final AdBlocked _self;
  final $Res Function(AdBlocked) _then;

/// Create a copy of AdPermission
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(AdBlocked(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as AdSkipReason,
  ));
}


}

/// @nodoc
mixin _$AdFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdFailure()';
}


}

/// @nodoc
class $AdFailureCopyWith<$Res>  {
$AdFailureCopyWith(AdFailure _, $Res Function(AdFailure) __);
}


/// Adds pattern-matching-related methods to [AdFailure].
extension AdFailurePatterns on AdFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AdNoAd value)?  noAd,TResult Function( AdFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AdNoAd() when noAd != null:
return noAd(_that);case AdFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AdNoAd value)  noAd,required TResult Function( AdFailed value)  failed,}){
final _that = this;
switch (_that) {
case AdNoAd():
return noAd(_that);case AdFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AdNoAd value)?  noAd,TResult? Function( AdFailed value)?  failed,}){
final _that = this;
switch (_that) {
case AdNoAd() when noAd != null:
return noAd(_that);case AdFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  noAd,TResult Function()?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AdNoAd() when noAd != null:
return noAd();case AdFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  noAd,required TResult Function()  failed,}) {final _that = this;
switch (_that) {
case AdNoAd():
return noAd();case AdFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  noAd,TResult? Function()?  failed,}) {final _that = this;
switch (_that) {
case AdNoAd() when noAd != null:
return noAd();case AdFailed() when failed != null:
return failed();case _:
  return null;

}
}

}

/// @nodoc


class AdNoAd implements AdFailure {
  const AdNoAd();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdNoAd);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdFailure.noAd()';
}


}




/// @nodoc


class AdFailed implements AdFailure {
  const AdFailed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdFailed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdFailure.failed()';
}


}




/// @nodoc
mixin _$AdOutcome {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdOutcome);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdOutcome()';
}


}

/// @nodoc
class $AdOutcomeCopyWith<$Res>  {
$AdOutcomeCopyWith(AdOutcome _, $Res Function(AdOutcome) __);
}


/// Adds pattern-matching-related methods to [AdOutcome].
extension AdOutcomePatterns on AdOutcome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AdShown value)?  shown,TResult Function( AdSkipped value)?  skipped,TResult Function( AdFailedOutcome value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AdShown() when shown != null:
return shown(_that);case AdSkipped() when skipped != null:
return skipped(_that);case AdFailedOutcome() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AdShown value)  shown,required TResult Function( AdSkipped value)  skipped,required TResult Function( AdFailedOutcome value)  failed,}){
final _that = this;
switch (_that) {
case AdShown():
return shown(_that);case AdSkipped():
return skipped(_that);case AdFailedOutcome():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AdShown value)?  shown,TResult? Function( AdSkipped value)?  skipped,TResult? Function( AdFailedOutcome value)?  failed,}){
final _that = this;
switch (_that) {
case AdShown() when shown != null:
return shown(_that);case AdSkipped() when skipped != null:
return skipped(_that);case AdFailedOutcome() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  shown,TResult Function( AdSkipReason reason)?  skipped,TResult Function( AdFailure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AdShown() when shown != null:
return shown();case AdSkipped() when skipped != null:
return skipped(_that.reason);case AdFailedOutcome() when failed != null:
return failed(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  shown,required TResult Function( AdSkipReason reason)  skipped,required TResult Function( AdFailure failure)  failed,}) {final _that = this;
switch (_that) {
case AdShown():
return shown();case AdSkipped():
return skipped(_that.reason);case AdFailedOutcome():
return failed(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  shown,TResult? Function( AdSkipReason reason)?  skipped,TResult? Function( AdFailure failure)?  failed,}) {final _that = this;
switch (_that) {
case AdShown() when shown != null:
return shown();case AdSkipped() when skipped != null:
return skipped(_that.reason);case AdFailedOutcome() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class AdShown implements AdOutcome {
  const AdShown();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdShown);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdOutcome.shown()';
}


}




/// @nodoc


class AdSkipped implements AdOutcome {
  const AdSkipped(this.reason);
  

 final  AdSkipReason reason;

/// Create a copy of AdOutcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdSkippedCopyWith<AdSkipped> get copyWith => _$AdSkippedCopyWithImpl<AdSkipped>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdSkipped&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'AdOutcome.skipped(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $AdSkippedCopyWith<$Res> implements $AdOutcomeCopyWith<$Res> {
  factory $AdSkippedCopyWith(AdSkipped value, $Res Function(AdSkipped) _then) = _$AdSkippedCopyWithImpl;
@useResult
$Res call({
 AdSkipReason reason
});




}
/// @nodoc
class _$AdSkippedCopyWithImpl<$Res>
    implements $AdSkippedCopyWith<$Res> {
  _$AdSkippedCopyWithImpl(this._self, this._then);

  final AdSkipped _self;
  final $Res Function(AdSkipped) _then;

/// Create a copy of AdOutcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(AdSkipped(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as AdSkipReason,
  ));
}


}

/// @nodoc


class AdFailedOutcome implements AdOutcome {
  const AdFailedOutcome(this.failure);
  

 final  AdFailure failure;

/// Create a copy of AdOutcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdFailedOutcomeCopyWith<AdFailedOutcome> get copyWith => _$AdFailedOutcomeCopyWithImpl<AdFailedOutcome>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdFailedOutcome&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'AdOutcome.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $AdFailedOutcomeCopyWith<$Res> implements $AdOutcomeCopyWith<$Res> {
  factory $AdFailedOutcomeCopyWith(AdFailedOutcome value, $Res Function(AdFailedOutcome) _then) = _$AdFailedOutcomeCopyWithImpl;
@useResult
$Res call({
 AdFailure failure
});


$AdFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$AdFailedOutcomeCopyWithImpl<$Res>
    implements $AdFailedOutcomeCopyWith<$Res> {
  _$AdFailedOutcomeCopyWithImpl(this._self, this._then);

  final AdFailedOutcome _self;
  final $Res Function(AdFailedOutcome) _then;

/// Create a copy of AdOutcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(AdFailedOutcome(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AdFailure,
  ));
}

/// Create a copy of AdOutcome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdFailureCopyWith<$Res> get failure {
  
  return $AdFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc
mixin _$RewardOutcome {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardOutcome);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RewardOutcome()';
}


}

/// @nodoc
class $RewardOutcomeCopyWith<$Res>  {
$RewardOutcomeCopyWith(RewardOutcome _, $Res Function(RewardOutcome) __);
}


/// Adds pattern-matching-related methods to [RewardOutcome].
extension RewardOutcomePatterns on RewardOutcome {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RewardEarned value)?  earned,TResult Function( RewardDismissed value)?  dismissed,TResult Function( RewardSkipped value)?  skipped,TResult Function( RewardFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RewardEarned() when earned != null:
return earned(_that);case RewardDismissed() when dismissed != null:
return dismissed(_that);case RewardSkipped() when skipped != null:
return skipped(_that);case RewardFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RewardEarned value)  earned,required TResult Function( RewardDismissed value)  dismissed,required TResult Function( RewardSkipped value)  skipped,required TResult Function( RewardFailed value)  failed,}){
final _that = this;
switch (_that) {
case RewardEarned():
return earned(_that);case RewardDismissed():
return dismissed(_that);case RewardSkipped():
return skipped(_that);case RewardFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RewardEarned value)?  earned,TResult? Function( RewardDismissed value)?  dismissed,TResult? Function( RewardSkipped value)?  skipped,TResult? Function( RewardFailed value)?  failed,}){
final _that = this;
switch (_that) {
case RewardEarned() when earned != null:
return earned(_that);case RewardDismissed() when dismissed != null:
return dismissed(_that);case RewardSkipped() when skipped != null:
return skipped(_that);case RewardFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int amount,  String type)?  earned,TResult Function()?  dismissed,TResult Function( AdSkipReason reason)?  skipped,TResult Function( AdFailure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RewardEarned() when earned != null:
return earned(_that.amount,_that.type);case RewardDismissed() when dismissed != null:
return dismissed();case RewardSkipped() when skipped != null:
return skipped(_that.reason);case RewardFailed() when failed != null:
return failed(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int amount,  String type)  earned,required TResult Function()  dismissed,required TResult Function( AdSkipReason reason)  skipped,required TResult Function( AdFailure failure)  failed,}) {final _that = this;
switch (_that) {
case RewardEarned():
return earned(_that.amount,_that.type);case RewardDismissed():
return dismissed();case RewardSkipped():
return skipped(_that.reason);case RewardFailed():
return failed(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int amount,  String type)?  earned,TResult? Function()?  dismissed,TResult? Function( AdSkipReason reason)?  skipped,TResult? Function( AdFailure failure)?  failed,}) {final _that = this;
switch (_that) {
case RewardEarned() when earned != null:
return earned(_that.amount,_that.type);case RewardDismissed() when dismissed != null:
return dismissed();case RewardSkipped() when skipped != null:
return skipped(_that.reason);case RewardFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class RewardEarned implements RewardOutcome {
  const RewardEarned({required this.amount, required this.type});
  

 final  int amount;
 final  String type;

/// Create a copy of RewardOutcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardEarnedCopyWith<RewardEarned> get copyWith => _$RewardEarnedCopyWithImpl<RewardEarned>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardEarned&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode {
    return Object.hash(runtimeType,amount,type);
}

@override
String toString() {
    return 'RewardOutcome.earned(amount: $amount, type: $type)';
}


}

/// @nodoc
abstract mixin class $RewardEarnedCopyWith<$Res> implements $RewardOutcomeCopyWith<$Res> {
  factory $RewardEarnedCopyWith(RewardEarned value, $Res Function(RewardEarned) _then) = _$RewardEarnedCopyWithImpl;
@useResult
$Res call({
 int amount, String type
});




}
/// @nodoc
class _$RewardEarnedCopyWithImpl<$Res>
    implements $RewardEarnedCopyWith<$Res> {
  _$RewardEarnedCopyWithImpl(this._self, this._then);

  final RewardEarned _self;
  final $Res Function(RewardEarned) _then;

/// Create a copy of RewardOutcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? type = null,}) {
  return _then(RewardEarned(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RewardDismissed implements RewardOutcome {
  const RewardDismissed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardDismissed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RewardOutcome.dismissed()';
}


}




/// @nodoc


class RewardSkipped implements RewardOutcome {
  const RewardSkipped(this.reason);
  

 final  AdSkipReason reason;

/// Create a copy of RewardOutcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardSkippedCopyWith<RewardSkipped> get copyWith => _$RewardSkippedCopyWithImpl<RewardSkipped>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardSkipped&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'RewardOutcome.skipped(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $RewardSkippedCopyWith<$Res> implements $RewardOutcomeCopyWith<$Res> {
  factory $RewardSkippedCopyWith(RewardSkipped value, $Res Function(RewardSkipped) _then) = _$RewardSkippedCopyWithImpl;
@useResult
$Res call({
 AdSkipReason reason
});




}
/// @nodoc
class _$RewardSkippedCopyWithImpl<$Res>
    implements $RewardSkippedCopyWith<$Res> {
  _$RewardSkippedCopyWithImpl(this._self, this._then);

  final RewardSkipped _self;
  final $Res Function(RewardSkipped) _then;

/// Create a copy of RewardOutcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(RewardSkipped(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as AdSkipReason,
  ));
}


}

/// @nodoc


class RewardFailed implements RewardOutcome {
  const RewardFailed(this.failure);
  

 final  AdFailure failure;

/// Create a copy of RewardOutcome
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardFailedCopyWith<RewardFailed> get copyWith => _$RewardFailedCopyWithImpl<RewardFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'RewardOutcome.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $RewardFailedCopyWith<$Res> implements $RewardOutcomeCopyWith<$Res> {
  factory $RewardFailedCopyWith(RewardFailed value, $Res Function(RewardFailed) _then) = _$RewardFailedCopyWithImpl;
@useResult
$Res call({
 AdFailure failure
});


$AdFailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$RewardFailedCopyWithImpl<$Res>
    implements $RewardFailedCopyWith<$Res> {
  _$RewardFailedCopyWithImpl(this._self, this._then);

  final RewardFailed _self;
  final $Res Function(RewardFailed) _then;

/// Create a copy of RewardOutcome
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(RewardFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AdFailure,
  ));
}

/// Create a copy of RewardOutcome
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdFailureCopyWith<$Res> get failure {
  
  return $AdFailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
