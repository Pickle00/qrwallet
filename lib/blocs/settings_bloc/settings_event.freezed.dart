// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SettingsStarted value)?  started,TResult Function( SettingsBiometricLockToggled value)?  biometricLockToggled,TResult Function( SettingsBoostBrightnessToggled value)?  boostBrightnessToggled,TResult Function( SettingsKeepScreenOnToggled value)?  keepScreenOnToggled,TResult Function( SettingsThemeModeSelected value)?  themeModeSelected,TResult Function( SettingsBackupRequested value)?  backupRequested,TResult Function( SettingsRestoreRequested value)?  restoreRequested,TResult Function( SettingsDeleteAllRequested value)?  deleteAllRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SettingsStarted() when started != null:
return started(_that);case SettingsBiometricLockToggled() when biometricLockToggled != null:
return biometricLockToggled(_that);case SettingsBoostBrightnessToggled() when boostBrightnessToggled != null:
return boostBrightnessToggled(_that);case SettingsKeepScreenOnToggled() when keepScreenOnToggled != null:
return keepScreenOnToggled(_that);case SettingsThemeModeSelected() when themeModeSelected != null:
return themeModeSelected(_that);case SettingsBackupRequested() when backupRequested != null:
return backupRequested(_that);case SettingsRestoreRequested() when restoreRequested != null:
return restoreRequested(_that);case SettingsDeleteAllRequested() when deleteAllRequested != null:
return deleteAllRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SettingsStarted value)  started,required TResult Function( SettingsBiometricLockToggled value)  biometricLockToggled,required TResult Function( SettingsBoostBrightnessToggled value)  boostBrightnessToggled,required TResult Function( SettingsKeepScreenOnToggled value)  keepScreenOnToggled,required TResult Function( SettingsThemeModeSelected value)  themeModeSelected,required TResult Function( SettingsBackupRequested value)  backupRequested,required TResult Function( SettingsRestoreRequested value)  restoreRequested,required TResult Function( SettingsDeleteAllRequested value)  deleteAllRequested,}){
final _that = this;
switch (_that) {
case SettingsStarted():
return started(_that);case SettingsBiometricLockToggled():
return biometricLockToggled(_that);case SettingsBoostBrightnessToggled():
return boostBrightnessToggled(_that);case SettingsKeepScreenOnToggled():
return keepScreenOnToggled(_that);case SettingsThemeModeSelected():
return themeModeSelected(_that);case SettingsBackupRequested():
return backupRequested(_that);case SettingsRestoreRequested():
return restoreRequested(_that);case SettingsDeleteAllRequested():
return deleteAllRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SettingsStarted value)?  started,TResult? Function( SettingsBiometricLockToggled value)?  biometricLockToggled,TResult? Function( SettingsBoostBrightnessToggled value)?  boostBrightnessToggled,TResult? Function( SettingsKeepScreenOnToggled value)?  keepScreenOnToggled,TResult? Function( SettingsThemeModeSelected value)?  themeModeSelected,TResult? Function( SettingsBackupRequested value)?  backupRequested,TResult? Function( SettingsRestoreRequested value)?  restoreRequested,TResult? Function( SettingsDeleteAllRequested value)?  deleteAllRequested,}){
final _that = this;
switch (_that) {
case SettingsStarted() when started != null:
return started(_that);case SettingsBiometricLockToggled() when biometricLockToggled != null:
return biometricLockToggled(_that);case SettingsBoostBrightnessToggled() when boostBrightnessToggled != null:
return boostBrightnessToggled(_that);case SettingsKeepScreenOnToggled() when keepScreenOnToggled != null:
return keepScreenOnToggled(_that);case SettingsThemeModeSelected() when themeModeSelected != null:
return themeModeSelected(_that);case SettingsBackupRequested() when backupRequested != null:
return backupRequested(_that);case SettingsRestoreRequested() when restoreRequested != null:
return restoreRequested(_that);case SettingsDeleteAllRequested() when deleteAllRequested != null:
return deleteAllRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( bool enabled)?  biometricLockToggled,TResult Function( bool enabled)?  boostBrightnessToggled,TResult Function( bool enabled)?  keepScreenOnToggled,TResult Function( AppThemeMode mode)?  themeModeSelected,TResult Function()?  backupRequested,TResult Function()?  restoreRequested,TResult Function()?  deleteAllRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SettingsStarted() when started != null:
return started();case SettingsBiometricLockToggled() when biometricLockToggled != null:
return biometricLockToggled(_that.enabled);case SettingsBoostBrightnessToggled() when boostBrightnessToggled != null:
return boostBrightnessToggled(_that.enabled);case SettingsKeepScreenOnToggled() when keepScreenOnToggled != null:
return keepScreenOnToggled(_that.enabled);case SettingsThemeModeSelected() when themeModeSelected != null:
return themeModeSelected(_that.mode);case SettingsBackupRequested() when backupRequested != null:
return backupRequested();case SettingsRestoreRequested() when restoreRequested != null:
return restoreRequested();case SettingsDeleteAllRequested() when deleteAllRequested != null:
return deleteAllRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( bool enabled)  biometricLockToggled,required TResult Function( bool enabled)  boostBrightnessToggled,required TResult Function( bool enabled)  keepScreenOnToggled,required TResult Function( AppThemeMode mode)  themeModeSelected,required TResult Function()  backupRequested,required TResult Function()  restoreRequested,required TResult Function()  deleteAllRequested,}) {final _that = this;
switch (_that) {
case SettingsStarted():
return started();case SettingsBiometricLockToggled():
return biometricLockToggled(_that.enabled);case SettingsBoostBrightnessToggled():
return boostBrightnessToggled(_that.enabled);case SettingsKeepScreenOnToggled():
return keepScreenOnToggled(_that.enabled);case SettingsThemeModeSelected():
return themeModeSelected(_that.mode);case SettingsBackupRequested():
return backupRequested();case SettingsRestoreRequested():
return restoreRequested();case SettingsDeleteAllRequested():
return deleteAllRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( bool enabled)?  biometricLockToggled,TResult? Function( bool enabled)?  boostBrightnessToggled,TResult? Function( bool enabled)?  keepScreenOnToggled,TResult? Function( AppThemeMode mode)?  themeModeSelected,TResult? Function()?  backupRequested,TResult? Function()?  restoreRequested,TResult? Function()?  deleteAllRequested,}) {final _that = this;
switch (_that) {
case SettingsStarted() when started != null:
return started();case SettingsBiometricLockToggled() when biometricLockToggled != null:
return biometricLockToggled(_that.enabled);case SettingsBoostBrightnessToggled() when boostBrightnessToggled != null:
return boostBrightnessToggled(_that.enabled);case SettingsKeepScreenOnToggled() when keepScreenOnToggled != null:
return keepScreenOnToggled(_that.enabled);case SettingsThemeModeSelected() when themeModeSelected != null:
return themeModeSelected(_that.mode);case SettingsBackupRequested() when backupRequested != null:
return backupRequested();case SettingsRestoreRequested() when restoreRequested != null:
return restoreRequested();case SettingsDeleteAllRequested() when deleteAllRequested != null:
return deleteAllRequested();case _:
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


class SettingsBiometricLockToggled implements SettingsEvent {
  const SettingsBiometricLockToggled({required this.enabled});
  

 final  bool enabled;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsBiometricLockToggledCopyWith<SettingsBiometricLockToggled> get copyWith => _$SettingsBiometricLockToggledCopyWithImpl<SettingsBiometricLockToggled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsBiometricLockToggled&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'SettingsEvent.biometricLockToggled(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $SettingsBiometricLockToggledCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory $SettingsBiometricLockToggledCopyWith(SettingsBiometricLockToggled value, $Res Function(SettingsBiometricLockToggled) _then) = _$SettingsBiometricLockToggledCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$SettingsBiometricLockToggledCopyWithImpl<$Res>
    implements $SettingsBiometricLockToggledCopyWith<$Res> {
  _$SettingsBiometricLockToggledCopyWithImpl(this._self, this._then);

  final SettingsBiometricLockToggled _self;
  final $Res Function(SettingsBiometricLockToggled) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(SettingsBiometricLockToggled(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class SettingsBoostBrightnessToggled implements SettingsEvent {
  const SettingsBoostBrightnessToggled({required this.enabled});
  

 final  bool enabled;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsBoostBrightnessToggledCopyWith<SettingsBoostBrightnessToggled> get copyWith => _$SettingsBoostBrightnessToggledCopyWithImpl<SettingsBoostBrightnessToggled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsBoostBrightnessToggled&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'SettingsEvent.boostBrightnessToggled(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $SettingsBoostBrightnessToggledCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory $SettingsBoostBrightnessToggledCopyWith(SettingsBoostBrightnessToggled value, $Res Function(SettingsBoostBrightnessToggled) _then) = _$SettingsBoostBrightnessToggledCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$SettingsBoostBrightnessToggledCopyWithImpl<$Res>
    implements $SettingsBoostBrightnessToggledCopyWith<$Res> {
  _$SettingsBoostBrightnessToggledCopyWithImpl(this._self, this._then);

  final SettingsBoostBrightnessToggled _self;
  final $Res Function(SettingsBoostBrightnessToggled) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(SettingsBoostBrightnessToggled(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class SettingsKeepScreenOnToggled implements SettingsEvent {
  const SettingsKeepScreenOnToggled({required this.enabled});
  

 final  bool enabled;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsKeepScreenOnToggledCopyWith<SettingsKeepScreenOnToggled> get copyWith => _$SettingsKeepScreenOnToggledCopyWithImpl<SettingsKeepScreenOnToggled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsKeepScreenOnToggled&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'SettingsEvent.keepScreenOnToggled(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $SettingsKeepScreenOnToggledCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory $SettingsKeepScreenOnToggledCopyWith(SettingsKeepScreenOnToggled value, $Res Function(SettingsKeepScreenOnToggled) _then) = _$SettingsKeepScreenOnToggledCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$SettingsKeepScreenOnToggledCopyWithImpl<$Res>
    implements $SettingsKeepScreenOnToggledCopyWith<$Res> {
  _$SettingsKeepScreenOnToggledCopyWithImpl(this._self, this._then);

  final SettingsKeepScreenOnToggled _self;
  final $Res Function(SettingsKeepScreenOnToggled) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(SettingsKeepScreenOnToggled(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class SettingsThemeModeSelected implements SettingsEvent {
  const SettingsThemeModeSelected({required this.mode});
  

 final  AppThemeMode mode;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsThemeModeSelectedCopyWith<SettingsThemeModeSelected> get copyWith => _$SettingsThemeModeSelectedCopyWithImpl<SettingsThemeModeSelected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsThemeModeSelected&&(identical(other.mode, mode) || other.mode == mode));
}


@override
int get hashCode => Object.hash(runtimeType,mode);

@override
String toString() {
  return 'SettingsEvent.themeModeSelected(mode: $mode)';
}


}

/// @nodoc
abstract mixin class $SettingsThemeModeSelectedCopyWith<$Res> implements $SettingsEventCopyWith<$Res> {
  factory $SettingsThemeModeSelectedCopyWith(SettingsThemeModeSelected value, $Res Function(SettingsThemeModeSelected) _then) = _$SettingsThemeModeSelectedCopyWithImpl;
@useResult
$Res call({
 AppThemeMode mode
});




}
/// @nodoc
class _$SettingsThemeModeSelectedCopyWithImpl<$Res>
    implements $SettingsThemeModeSelectedCopyWith<$Res> {
  _$SettingsThemeModeSelectedCopyWithImpl(this._self, this._then);

  final SettingsThemeModeSelected _self;
  final $Res Function(SettingsThemeModeSelected) _then;

/// Create a copy of SettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? mode = null,}) {
  return _then(SettingsThemeModeSelected(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,
  ));
}


}

/// @nodoc


class SettingsBackupRequested implements SettingsEvent {
  const SettingsBackupRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsBackupRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsEvent.backupRequested()';
}


}




/// @nodoc


class SettingsRestoreRequested implements SettingsEvent {
  const SettingsRestoreRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsRestoreRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsEvent.restoreRequested()';
}


}




/// @nodoc


class SettingsDeleteAllRequested implements SettingsEvent {
  const SettingsDeleteAllRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsDeleteAllRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsEvent.deleteAllRequested()';
}


}




// dart format on
