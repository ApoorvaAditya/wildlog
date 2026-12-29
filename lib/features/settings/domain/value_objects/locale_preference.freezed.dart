// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'locale_preference.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocalePreference {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalePreference);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LocalePreference()';
}


}

/// @nodoc
class $LocalePreferenceCopyWith<$Res>  {
$LocalePreferenceCopyWith(LocalePreference _, $Res Function(LocalePreference) __);
}


/// Adds pattern-matching-related methods to [LocalePreference].
extension LocalePreferencePatterns on LocalePreference {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LocaleSystem value)?  system,TResult Function( LocaleLanguage value)?  language,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LocaleSystem() when system != null:
return system(_that);case LocaleLanguage() when language != null:
return language(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LocaleSystem value)  system,required TResult Function( LocaleLanguage value)  language,}){
final _that = this;
switch (_that) {
case LocaleSystem():
return system(_that);case LocaleLanguage():
return language(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LocaleSystem value)?  system,TResult? Function( LocaleLanguage value)?  language,}){
final _that = this;
switch (_that) {
case LocaleSystem() when system != null:
return system(_that);case LocaleLanguage() when language != null:
return language(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  system,TResult Function( AppLanguage language)?  language,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LocaleSystem() when system != null:
return system();case LocaleLanguage() when language != null:
return language(_that.language);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  system,required TResult Function( AppLanguage language)  language,}) {final _that = this;
switch (_that) {
case LocaleSystem():
return system();case LocaleLanguage():
return language(_that.language);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  system,TResult? Function( AppLanguage language)?  language,}) {final _that = this;
switch (_that) {
case LocaleSystem() when system != null:
return system();case LocaleLanguage() when language != null:
return language(_that.language);case _:
  return null;

}
}

}

/// @nodoc


class LocaleSystem implements LocalePreference {
  const LocaleSystem();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LocaleSystem);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LocalePreference.system()';
}


}




/// @nodoc


class LocaleLanguage implements LocalePreference {
  const LocaleLanguage(this.language);
  

 final  AppLanguage language;

/// Create a copy of LocalePreference
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocaleLanguageCopyWith<LocaleLanguage> get copyWith => _$LocaleLanguageCopyWithImpl<LocaleLanguage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LocaleLanguage&&(identical(other.language, language) || other.language == language));
}


@override
int get hashCode {
    return Object.hash(runtimeType,language);
}

@override
String toString() {
    return 'LocalePreference.language(language: $language)';
}


}

/// @nodoc
abstract mixin class $LocaleLanguageCopyWith<$Res> implements $LocalePreferenceCopyWith<$Res> {
  factory $LocaleLanguageCopyWith(LocaleLanguage value, $Res Function(LocaleLanguage) _then) = _$LocaleLanguageCopyWithImpl;
@useResult
$Res call({
 AppLanguage language
});




}
/// @nodoc
class _$LocaleLanguageCopyWithImpl<$Res>
    implements $LocaleLanguageCopyWith<$Res> {
  _$LocaleLanguageCopyWithImpl(this._self, this._then);

  final LocaleLanguage _self;
  final $Res Function(LocaleLanguage) _then;

/// Create a copy of LocalePreference
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? language = null,}) {
  return _then(LocaleLanguage(
null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as AppLanguage,
  ));
}


}

// dart format on
