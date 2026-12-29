// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SettingsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsEvent()';
}


}

/// @nodoc
class $SettingsEventCopyWith<$Res>  {
$SettingsEventCopyWith(SettingsEvent _, $Res Function(SettingsEvent) __);
}


/// Adds pattern-matching-related methods to [SettingsEvent].
extension SettingsEventPatterns on SettingsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SettingsStarted value)?  started,TResult Function( SettingsThemeChanged value)?  themeChanged,TResult Function( SettingsLocaleChanged value)?  localeChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SettingsStarted() when started != null:
return started(_that);case SettingsThemeChanged() when themeChanged != null:
return themeChanged(_that);case SettingsLocaleChanged() when localeChanged != null:
return localeChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SettingsStarted value)  started,required TResult Function( SettingsThemeChanged value)  themeChanged,required TResult Function( SettingsLocaleChanged value)  localeChanged,}){
final _that = this;
switch (_that) {
case SettingsStarted():
return started(_that);case SettingsThemeChanged():
return themeChanged(_that);case SettingsLocaleChanged():
return localeChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SettingsStarted value)?  started,TResult? Function( SettingsThemeChanged value)?  themeChanged,TResult? Function( SettingsLocaleChanged value)?  localeChanged,}){
final _that = this;
switch (_that) {
case SettingsStarted() when started != null:
return started(_that);case SettingsThemeChanged() when themeChanged != null:
return themeChanged(_that);case SettingsLocaleChanged() when localeChanged != null:
return localeChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( ThemePreference theme)?  themeChanged,TResult Function( LocalePreference locale)?  localeChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SettingsStarted() when started != null:
return started();case SettingsThemeChanged() when themeChanged != null:
return themeChanged(_that.theme);case SettingsLocaleChanged() when localeChanged != null:
return localeChanged(_that.locale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( ThemePreference theme)  themeChanged,required TResult Function( LocalePreference locale)  localeChanged,}) {final _that = this;
switch (_that) {
case SettingsStarted():
return started();case SettingsThemeChanged():
return themeChanged(_that.theme);case SettingsLocaleChanged():
return localeChanged(_that.locale);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( ThemePreference theme)?  themeChanged,TResult? Function( LocalePreference locale)?  localeChanged,}) {final _that = this;
switch (_that) {
case SettingsStarted() when started != null:
return started();case SettingsThemeChanged() when themeChanged != null:
return themeChanged(_that.theme);case SettingsLocaleChanged() when localeChanged != null:
return localeChanged(_that.locale);case _:
  return null;

}
}

}

/// @nodoc


class SettingsStarted implements SettingsEvent {
  const SettingsStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsEvent.started()';
}


}




/// @nodoc


class SettingsThemeChanged implements SettingsEvent {
  const SettingsThemeChanged(this.theme);
  

 final  ThemePreference theme;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsThemeChangedCopyWith<SettingsThemeChanged> get copyWith => _$SettingsThemeChangedCopyWithImpl<SettingsThemeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsThemeChanged&&(identical(other.theme, theme) || other.theme == theme));
}


@override
int get hashCode {
    return Object.hash(runtimeType,theme);
}

@override
String toString() {
    return 'SettingsEvent.themeChanged(theme: $theme)';
}


}

/// @nodoc
abstract mixin class $SettingsThemeChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory $SettingsThemeChangedCopyWith(SettingsThemeChanged value, $Res Function(SettingsThemeChanged) _then) = _$SettingsThemeChangedCopyWithImpl;
@useResult
$Res call({
 ThemePreference theme
});




}
/// @nodoc
class _$SettingsThemeChangedCopyWithImpl<$Res>
    implements $SettingsThemeChangedCopyWith<$Res> {
  _$SettingsThemeChangedCopyWithImpl(this._self, this._then);

  final SettingsThemeChanged _self;
  final $Res Function(SettingsThemeChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? theme = null,}) {
  return _then(SettingsThemeChanged(
null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as ThemePreference,
  ));
}


}

/// @nodoc


class SettingsLocaleChanged implements SettingsEvent {
  const SettingsLocaleChanged(this.locale);
  

 final  LocalePreference locale;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsLocaleChangedCopyWith<SettingsLocaleChanged> get copyWith => _$SettingsLocaleChangedCopyWithImpl<SettingsLocaleChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsLocaleChanged&&(identical(other.locale, locale) || other.locale == locale));
}


@override
int get hashCode {
    return Object.hash(runtimeType,locale);
}

@override
String toString() {
    return 'SettingsEvent.localeChanged(locale: $locale)';
}


}

/// @nodoc
abstract mixin class $SettingsLocaleChangedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory $SettingsLocaleChangedCopyWith(SettingsLocaleChanged value, $Res Function(SettingsLocaleChanged) _then) = _$SettingsLocaleChangedCopyWithImpl;
@useResult
$Res call({
 LocalePreference locale
});


$LocalePreferenceCopyWith<$Res> get locale;

}
/// @nodoc
class _$SettingsLocaleChangedCopyWithImpl<$Res>
    implements $SettingsLocaleChangedCopyWith<$Res> {
  _$SettingsLocaleChangedCopyWithImpl(this._self, this._then);

  final SettingsLocaleChanged _self;
  final $Res Function(SettingsLocaleChanged) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? locale = null,}) {
  return _then(SettingsLocaleChanged(
null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as LocalePreference,
  ));
}

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalePreferenceCopyWith<$Res> get locale {
  
  return $LocalePreferenceCopyWith<$Res>(_self.locale, (value) {
    return _then(_self.copyWith(locale: value));
  });
}
}

/// @nodoc
mixin _$SettingsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsState()';
}


}

/// @nodoc
class $SettingsStateCopyWith<$Res>  {
$SettingsStateCopyWith(SettingsState _, $Res Function(SettingsState) __);
}


/// Adds pattern-matching-related methods to [SettingsState].
extension SettingsStatePatterns on SettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SettingsInitial value)?  initial,TResult Function( SettingsReady value)?  ready,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SettingsInitial() when initial != null:
return initial(_that);case SettingsReady() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SettingsInitial value)  initial,required TResult Function( SettingsReady value)  ready,}){
final _that = this;
switch (_that) {
case SettingsInitial():
return initial(_that);case SettingsReady():
return ready(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SettingsInitial value)?  initial,TResult? Function( SettingsReady value)?  ready,}){
final _that = this;
switch (_that) {
case SettingsInitial() when initial != null:
return initial(_that);case SettingsReady() when ready != null:
return ready(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( AppSettings settings,  Option<SettingsFailure> failure)?  ready,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SettingsInitial() when initial != null:
return initial();case SettingsReady() when ready != null:
return ready(_that.settings,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( AppSettings settings,  Option<SettingsFailure> failure)  ready,}) {final _that = this;
switch (_that) {
case SettingsInitial():
return initial();case SettingsReady():
return ready(_that.settings,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( AppSettings settings,  Option<SettingsFailure> failure)?  ready,}) {final _that = this;
switch (_that) {
case SettingsInitial() when initial != null:
return initial();case SettingsReady() when ready != null:
return ready(_that.settings,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class SettingsInitial implements SettingsState {
  const SettingsInitial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SettingsState.initial()';
}


}




/// @nodoc


class SettingsReady implements SettingsState {
  const SettingsReady(this.settings, {this.failure = const None()});
  

 final  AppSettings settings;
@JsonKey() final  Option<SettingsFailure> failure;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsReadyCopyWith<SettingsReady> get copyWith => _$SettingsReadyCopyWithImpl<SettingsReady>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsReady&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,settings,failure);
}

@override
String toString() {
    return 'SettingsState.ready(settings: $settings, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $SettingsReadyCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory $SettingsReadyCopyWith(SettingsReady value, $Res Function(SettingsReady) _then) = _$SettingsReadyCopyWithImpl;
@useResult
$Res call({
 AppSettings settings, Option<SettingsFailure> failure
});


$AppSettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$SettingsReadyCopyWithImpl<$Res>
    implements $SettingsReadyCopyWith<$Res> {
  _$SettingsReadyCopyWithImpl(this._self, this._then);

  final SettingsReady _self;
  final $Res Function(SettingsReady) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? settings = null,Object? failure = null,}) {
  return _then(SettingsReady(
null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as AppSettings,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Option<SettingsFailure>,
  ));
}

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<$Res> get settings {
  
  return $AppSettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

// dart format on
