// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'desktop_update_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SecureUrl {

 HttpUrl get url;



@override
bool operator ==(Object other) {
  final _this = this as SecureUrl;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SecureUrl&&(identical(other.url, _this.url) || other.url == _this.url));
}


@override
int get hashCode {
  final _this = this as SecureUrl;
  return Object.hash(runtimeType,_this.url);
}



}





/// @nodoc


class _SecureUrl extends SecureUrl {
  const _SecureUrl(this.url): super._();
  

@override final  HttpUrl url;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SecureUrl&&(identical(other.url, url) || other.url == url));
}


@override
int get hashCode {
    return Object.hash(runtimeType,url);
}



}




/// @nodoc
mixin _$DesktopRelease {

 AppVersion get version; Option<String> get notes; Map<DesktopPlatform, SecureUrl> get downloads;



@override
bool operator ==(Object other) {
  final _this = this as DesktopRelease;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopRelease&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&const DeepCollectionEquality().equals(other.downloads, _this.downloads));
}


@override
int get hashCode {
  final _this = this as DesktopRelease;
  return Object.hash(runtimeType,_this.version,_this.notes,const DeepCollectionEquality().hash(_this.downloads));
}

@override
String toString() {
  final _this = this as DesktopRelease;
  return 'DesktopRelease(version: ${_this.version}, notes: ${_this.notes}, downloads: ${_this.downloads})';
}


}





/// @nodoc


class _DesktopRelease extends DesktopRelease {
  const _DesktopRelease({required this.version, required this.notes, required  Map<DesktopPlatform, SecureUrl> downloads}): _downloads = downloads,super._();
  

@override final  AppVersion version;
@override final  Option<String> notes;
 final  Map<DesktopPlatform, SecureUrl> _downloads;
@override Map<DesktopPlatform, SecureUrl> get downloads {
  if (_downloads is EqualUnmodifiableMapView) return _downloads;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_downloads);
}





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DesktopRelease&&(identical(other.version, version) || other.version == version)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.downloads, _downloads));
}


@override
int get hashCode {
    return Object.hash(runtimeType,version,notes,const DeepCollectionEquality().hash(_downloads));
}

@override
String toString() {
    return 'DesktopRelease._internal(version: $version, notes: $notes, downloads: $downloads)';
}


}




/// @nodoc
mixin _$DesktopUpdateStatus {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopUpdateStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DesktopUpdateStatus()';
}


}

/// @nodoc
class $DesktopUpdateStatusCopyWith<$Res>  {
$DesktopUpdateStatusCopyWith(DesktopUpdateStatus _, $Res Function(DesktopUpdateStatus) __);
}


/// Adds pattern-matching-related methods to [DesktopUpdateStatus].
extension DesktopUpdateStatusPatterns on DesktopUpdateStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DesktopUpToDate value)?  upToDate,TResult Function( DesktopUpdateAvailable value)?  available,TResult Function( DesktopUpdateRequired value)?  required,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DesktopUpToDate() when upToDate != null:
return upToDate(_that);case DesktopUpdateAvailable() when available != null:
return available(_that);case DesktopUpdateRequired() when required != null:
return required(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DesktopUpToDate value)  upToDate,required TResult Function( DesktopUpdateAvailable value)  available,required TResult Function( DesktopUpdateRequired value)  required,}){
final _that = this;
switch (_that) {
case DesktopUpToDate():
return upToDate(_that);case DesktopUpdateAvailable():
return available(_that);case DesktopUpdateRequired():
return required(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DesktopUpToDate value)?  upToDate,TResult? Function( DesktopUpdateAvailable value)?  available,TResult? Function( DesktopUpdateRequired value)?  required,}){
final _that = this;
switch (_that) {
case DesktopUpToDate() when upToDate != null:
return upToDate(_that);case DesktopUpdateAvailable() when available != null:
return available(_that);case DesktopUpdateRequired() when required != null:
return required(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  upToDate,TResult Function( DesktopRelease release,  SecureUrl download)?  available,TResult Function( DesktopRelease release,  SecureUrl download)?  required,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DesktopUpToDate() when upToDate != null:
return upToDate();case DesktopUpdateAvailable() when available != null:
return available(_that.release,_that.download);case DesktopUpdateRequired() when required != null:
return required(_that.release,_that.download);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  upToDate,required TResult Function( DesktopRelease release,  SecureUrl download)  available,required TResult Function( DesktopRelease release,  SecureUrl download)  required,}) {final _that = this;
switch (_that) {
case DesktopUpToDate():
return upToDate();case DesktopUpdateAvailable():
return available(_that.release,_that.download);case DesktopUpdateRequired():
return required(_that.release,_that.download);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  upToDate,TResult? Function( DesktopRelease release,  SecureUrl download)?  available,TResult? Function( DesktopRelease release,  SecureUrl download)?  required,}) {final _that = this;
switch (_that) {
case DesktopUpToDate() when upToDate != null:
return upToDate();case DesktopUpdateAvailable() when available != null:
return available(_that.release,_that.download);case DesktopUpdateRequired() when required != null:
return required(_that.release,_that.download);case _:
  return null;

}
}

}

/// @nodoc


class DesktopUpToDate implements DesktopUpdateStatus {
  const DesktopUpToDate();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopUpToDate);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DesktopUpdateStatus.upToDate()';
}


}




/// @nodoc


class DesktopUpdateAvailable implements DesktopUpdateStatus {
  const DesktopUpdateAvailable({required this.release, required this.download});
  

 final  DesktopRelease release;
 final  SecureUrl download;

/// Create a copy of DesktopUpdateStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DesktopUpdateAvailableCopyWith<DesktopUpdateAvailable> get copyWith => _$DesktopUpdateAvailableCopyWithImpl<DesktopUpdateAvailable>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopUpdateAvailable&&(identical(other.release, release) || other.release == release)&&(identical(other.download, download) || other.download == download));
}


@override
int get hashCode {
    return Object.hash(runtimeType,release,download);
}

@override
String toString() {
    return 'DesktopUpdateStatus.available(release: $release, download: $download)';
}


}

/// @nodoc
abstract mixin class $DesktopUpdateAvailableCopyWith<$Res> implements $DesktopUpdateStatusCopyWith<$Res> {
  factory $DesktopUpdateAvailableCopyWith(DesktopUpdateAvailable value, $Res Function(DesktopUpdateAvailable) _then) = _$DesktopUpdateAvailableCopyWithImpl;
@useResult
$Res call({
 DesktopRelease release, SecureUrl download
});




}
/// @nodoc
class _$DesktopUpdateAvailableCopyWithImpl<$Res>
    implements $DesktopUpdateAvailableCopyWith<$Res> {
  _$DesktopUpdateAvailableCopyWithImpl(this._self, this._then);

  final DesktopUpdateAvailable _self;
  final $Res Function(DesktopUpdateAvailable) _then;

/// Create a copy of DesktopUpdateStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? release = null,Object? download = null,}) {
  return _then(DesktopUpdateAvailable(
release: null == release ? _self.release : release // ignore: cast_nullable_to_non_nullable
as DesktopRelease,download: null == download ? _self.download : download // ignore: cast_nullable_to_non_nullable
as SecureUrl,
  ));
}


}

/// @nodoc


class DesktopUpdateRequired implements DesktopUpdateStatus {
  const DesktopUpdateRequired({required this.release, required this.download});
  

 final  DesktopRelease release;
 final  SecureUrl download;

/// Create a copy of DesktopUpdateStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DesktopUpdateRequiredCopyWith<DesktopUpdateRequired> get copyWith => _$DesktopUpdateRequiredCopyWithImpl<DesktopUpdateRequired>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopUpdateRequired&&(identical(other.release, release) || other.release == release)&&(identical(other.download, download) || other.download == download));
}


@override
int get hashCode {
    return Object.hash(runtimeType,release,download);
}

@override
String toString() {
    return 'DesktopUpdateStatus.required(release: $release, download: $download)';
}


}

/// @nodoc
abstract mixin class $DesktopUpdateRequiredCopyWith<$Res> implements $DesktopUpdateStatusCopyWith<$Res> {
  factory $DesktopUpdateRequiredCopyWith(DesktopUpdateRequired value, $Res Function(DesktopUpdateRequired) _then) = _$DesktopUpdateRequiredCopyWithImpl;
@useResult
$Res call({
 DesktopRelease release, SecureUrl download
});




}
/// @nodoc
class _$DesktopUpdateRequiredCopyWithImpl<$Res>
    implements $DesktopUpdateRequiredCopyWith<$Res> {
  _$DesktopUpdateRequiredCopyWithImpl(this._self, this._then);

  final DesktopUpdateRequired _self;
  final $Res Function(DesktopUpdateRequired) _then;

/// Create a copy of DesktopUpdateStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? release = null,Object? download = null,}) {
  return _then(DesktopUpdateRequired(
release: null == release ? _self.release : release // ignore: cast_nullable_to_non_nullable
as DesktopRelease,download: null == download ? _self.download : download // ignore: cast_nullable_to_non_nullable
as SecureUrl,
  ));
}


}

/// @nodoc
mixin _$DesktopUpdateFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopUpdateFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DesktopUpdateFailure()';
}


}

/// @nodoc
class $DesktopUpdateFailureCopyWith<$Res>  {
$DesktopUpdateFailureCopyWith(DesktopUpdateFailure _, $Res Function(DesktopUpdateFailure) __);
}


/// Adds pattern-matching-related methods to [DesktopUpdateFailure].
extension DesktopUpdateFailurePatterns on DesktopUpdateFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DesktopUpdateUnavailable value)?  unavailable,TResult Function( DesktopUpdateBadFeed value)?  badFeed,TResult Function( DesktopUpdateUnknownInstalled value)?  unknownInstalledVersion,TResult Function( DesktopUpdateUnsupportedPlatform value)?  unsupportedPlatform,TResult Function( DesktopUpdateNoBuild value)?  noBuildForPlatform,TResult Function( DesktopUpdateCannotOpen value)?  cannotOpen,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DesktopUpdateUnavailable() when unavailable != null:
return unavailable(_that);case DesktopUpdateBadFeed() when badFeed != null:
return badFeed(_that);case DesktopUpdateUnknownInstalled() when unknownInstalledVersion != null:
return unknownInstalledVersion(_that);case DesktopUpdateUnsupportedPlatform() when unsupportedPlatform != null:
return unsupportedPlatform(_that);case DesktopUpdateNoBuild() when noBuildForPlatform != null:
return noBuildForPlatform(_that);case DesktopUpdateCannotOpen() when cannotOpen != null:
return cannotOpen(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DesktopUpdateUnavailable value)  unavailable,required TResult Function( DesktopUpdateBadFeed value)  badFeed,required TResult Function( DesktopUpdateUnknownInstalled value)  unknownInstalledVersion,required TResult Function( DesktopUpdateUnsupportedPlatform value)  unsupportedPlatform,required TResult Function( DesktopUpdateNoBuild value)  noBuildForPlatform,required TResult Function( DesktopUpdateCannotOpen value)  cannotOpen,}){
final _that = this;
switch (_that) {
case DesktopUpdateUnavailable():
return unavailable(_that);case DesktopUpdateBadFeed():
return badFeed(_that);case DesktopUpdateUnknownInstalled():
return unknownInstalledVersion(_that);case DesktopUpdateUnsupportedPlatform():
return unsupportedPlatform(_that);case DesktopUpdateNoBuild():
return noBuildForPlatform(_that);case DesktopUpdateCannotOpen():
return cannotOpen(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DesktopUpdateUnavailable value)?  unavailable,TResult? Function( DesktopUpdateBadFeed value)?  badFeed,TResult? Function( DesktopUpdateUnknownInstalled value)?  unknownInstalledVersion,TResult? Function( DesktopUpdateUnsupportedPlatform value)?  unsupportedPlatform,TResult? Function( DesktopUpdateNoBuild value)?  noBuildForPlatform,TResult? Function( DesktopUpdateCannotOpen value)?  cannotOpen,}){
final _that = this;
switch (_that) {
case DesktopUpdateUnavailable() when unavailable != null:
return unavailable(_that);case DesktopUpdateBadFeed() when badFeed != null:
return badFeed(_that);case DesktopUpdateUnknownInstalled() when unknownInstalledVersion != null:
return unknownInstalledVersion(_that);case DesktopUpdateUnsupportedPlatform() when unsupportedPlatform != null:
return unsupportedPlatform(_that);case DesktopUpdateNoBuild() when noBuildForPlatform != null:
return noBuildForPlatform(_that);case DesktopUpdateCannotOpen() when cannotOpen != null:
return cannotOpen(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unavailable,TResult Function()?  badFeed,TResult Function()?  unknownInstalledVersion,TResult Function()?  unsupportedPlatform,TResult Function()?  noBuildForPlatform,TResult Function()?  cannotOpen,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DesktopUpdateUnavailable() when unavailable != null:
return unavailable();case DesktopUpdateBadFeed() when badFeed != null:
return badFeed();case DesktopUpdateUnknownInstalled() when unknownInstalledVersion != null:
return unknownInstalledVersion();case DesktopUpdateUnsupportedPlatform() when unsupportedPlatform != null:
return unsupportedPlatform();case DesktopUpdateNoBuild() when noBuildForPlatform != null:
return noBuildForPlatform();case DesktopUpdateCannotOpen() when cannotOpen != null:
return cannotOpen();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unavailable,required TResult Function()  badFeed,required TResult Function()  unknownInstalledVersion,required TResult Function()  unsupportedPlatform,required TResult Function()  noBuildForPlatform,required TResult Function()  cannotOpen,}) {final _that = this;
switch (_that) {
case DesktopUpdateUnavailable():
return unavailable();case DesktopUpdateBadFeed():
return badFeed();case DesktopUpdateUnknownInstalled():
return unknownInstalledVersion();case DesktopUpdateUnsupportedPlatform():
return unsupportedPlatform();case DesktopUpdateNoBuild():
return noBuildForPlatform();case DesktopUpdateCannotOpen():
return cannotOpen();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unavailable,TResult? Function()?  badFeed,TResult? Function()?  unknownInstalledVersion,TResult? Function()?  unsupportedPlatform,TResult? Function()?  noBuildForPlatform,TResult? Function()?  cannotOpen,}) {final _that = this;
switch (_that) {
case DesktopUpdateUnavailable() when unavailable != null:
return unavailable();case DesktopUpdateBadFeed() when badFeed != null:
return badFeed();case DesktopUpdateUnknownInstalled() when unknownInstalledVersion != null:
return unknownInstalledVersion();case DesktopUpdateUnsupportedPlatform() when unsupportedPlatform != null:
return unsupportedPlatform();case DesktopUpdateNoBuild() when noBuildForPlatform != null:
return noBuildForPlatform();case DesktopUpdateCannotOpen() when cannotOpen != null:
return cannotOpen();case _:
  return null;

}
}

}

/// @nodoc


class DesktopUpdateUnavailable implements DesktopUpdateFailure {
  const DesktopUpdateUnavailable();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopUpdateUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DesktopUpdateFailure.unavailable()';
}


}




/// @nodoc


class DesktopUpdateBadFeed implements DesktopUpdateFailure {
  const DesktopUpdateBadFeed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopUpdateBadFeed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DesktopUpdateFailure.badFeed()';
}


}




/// @nodoc


class DesktopUpdateUnknownInstalled implements DesktopUpdateFailure {
  const DesktopUpdateUnknownInstalled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopUpdateUnknownInstalled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DesktopUpdateFailure.unknownInstalledVersion()';
}


}




/// @nodoc


class DesktopUpdateUnsupportedPlatform implements DesktopUpdateFailure {
  const DesktopUpdateUnsupportedPlatform();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopUpdateUnsupportedPlatform);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DesktopUpdateFailure.unsupportedPlatform()';
}


}




/// @nodoc


class DesktopUpdateNoBuild implements DesktopUpdateFailure {
  const DesktopUpdateNoBuild();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopUpdateNoBuild);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DesktopUpdateFailure.noBuildForPlatform()';
}


}




/// @nodoc


class DesktopUpdateCannotOpen implements DesktopUpdateFailure {
  const DesktopUpdateCannotOpen();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopUpdateCannotOpen);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DesktopUpdateFailure.cannotOpen()';
}


}




/// @nodoc
mixin _$DesktopUpdateSettings {

 SecureUrl get feedUrl;
/// Create a copy of DesktopUpdateSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DesktopUpdateSettingsCopyWith<DesktopUpdateSettings> get copyWith => _$DesktopUpdateSettingsCopyWithImpl<DesktopUpdateSettings>(this as DesktopUpdateSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DesktopUpdateSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopUpdateSettings&&(identical(other.feedUrl, _this.feedUrl) || other.feedUrl == _this.feedUrl));
}


@override
int get hashCode {
  final _this = this as DesktopUpdateSettings;
  return Object.hash(runtimeType,_this.feedUrl);
}

@override
String toString() {
  final _this = this as DesktopUpdateSettings;
  return 'DesktopUpdateSettings(feedUrl: ${_this.feedUrl})';
}


}

/// @nodoc
abstract mixin class $DesktopUpdateSettingsCopyWith<$Res>  {
  factory $DesktopUpdateSettingsCopyWith(DesktopUpdateSettings value, $Res Function(DesktopUpdateSettings) _then) = _$DesktopUpdateSettingsCopyWithImpl;
@useResult
$Res call({
 SecureUrl feedUrl
});




}
/// @nodoc
class _$DesktopUpdateSettingsCopyWithImpl<$Res>
    implements $DesktopUpdateSettingsCopyWith<$Res> {
  _$DesktopUpdateSettingsCopyWithImpl(this._self, this._then);

  final DesktopUpdateSettings _self;
  final $Res Function(DesktopUpdateSettings) _then;

/// Create a copy of DesktopUpdateSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? feedUrl = null,}) {
  return _then(DesktopUpdateSettings(
feedUrl: null == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as SecureUrl,
  ));
}

}


/// Adds pattern-matching-related methods to [DesktopUpdateSettings].
extension DesktopUpdateSettingsPatterns on DesktopUpdateSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DesktopUpdateSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DesktopUpdateSettings() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DesktopUpdateSettings value)  $default,){
final _that = this;
switch (_that) {
case _DesktopUpdateSettings():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DesktopUpdateSettings value)?  $default,){
final _that = this;
switch (_that) {
case _DesktopUpdateSettings() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SecureUrl feedUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DesktopUpdateSettings() when $default != null:
return $default(_that.feedUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SecureUrl feedUrl)  $default,) {final _that = this;
switch (_that) {
case _DesktopUpdateSettings():
return $default(_that.feedUrl);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SecureUrl feedUrl)?  $default,) {final _that = this;
switch (_that) {
case _DesktopUpdateSettings() when $default != null:
return $default(_that.feedUrl);case _:
  return null;

}
}

}

/// @nodoc


class _DesktopUpdateSettings implements DesktopUpdateSettings {
  const _DesktopUpdateSettings({required this.feedUrl});
  

@override final  SecureUrl feedUrl;

/// Create a copy of DesktopUpdateSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DesktopUpdateSettingsCopyWith<_DesktopUpdateSettings> get copyWith => __$DesktopUpdateSettingsCopyWithImpl<_DesktopUpdateSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DesktopUpdateSettings&&(identical(other.feedUrl, feedUrl) || other.feedUrl == feedUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,feedUrl);
}

@override
String toString() {
    return 'DesktopUpdateSettings(feedUrl: $feedUrl)';
}


}

/// @nodoc
abstract mixin class _$DesktopUpdateSettingsCopyWith<$Res> implements $DesktopUpdateSettingsCopyWith<$Res> {
  factory _$DesktopUpdateSettingsCopyWith(_DesktopUpdateSettings value, $Res Function(_DesktopUpdateSettings) _then) = __$DesktopUpdateSettingsCopyWithImpl;
@override @useResult
$Res call({
 SecureUrl feedUrl
});




}
/// @nodoc
class __$DesktopUpdateSettingsCopyWithImpl<$Res>
    implements _$DesktopUpdateSettingsCopyWith<$Res> {
  __$DesktopUpdateSettingsCopyWithImpl(this._self, this._then);

  final _DesktopUpdateSettings _self;
  final $Res Function(_DesktopUpdateSettings) _then;

/// Create a copy of DesktopUpdateSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? feedUrl = null,}) {
  return _then(_DesktopUpdateSettings(
feedUrl: null == feedUrl ? _self.feedUrl : feedUrl // ignore: cast_nullable_to_non_nullable
as SecureUrl,
  ));
}


}

// dart format on
