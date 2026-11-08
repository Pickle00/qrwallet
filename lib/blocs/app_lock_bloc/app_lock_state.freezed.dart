// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_lock_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppLockState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppLockState()';
}


}

/// @nodoc
class $AppLockStateCopyWith<$Res>  {
$AppLockStateCopyWith(AppLockState _, $Res Function(AppLockState) __);
}


/// Adds pattern-matching-related methods to [AppLockState].
extension AppLockStatePatterns on AppLockState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AppLockInitial value)?  initial,TResult Function( AppLockLoading value)?  loading,TResult Function( AppLockSuccess value)?  success,TResult Function( AppLockError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AppLockInitial() when initial != null:
return initial(_that);case AppLockLoading() when loading != null:
return loading(_that);case AppLockSuccess() when success != null:
return success(_that);case AppLockError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AppLockInitial value)  initial,required TResult Function( AppLockLoading value)  loading,required TResult Function( AppLockSuccess value)  success,required TResult Function( AppLockError value)  error,}){
final _that = this;
switch (_that) {
case AppLockInitial():
return initial(_that);case AppLockLoading():
return loading(_that);case AppLockSuccess():
return success(_that);case AppLockError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AppLockInitial value)?  initial,TResult? Function( AppLockLoading value)?  loading,TResult? Function( AppLockSuccess value)?  success,TResult? Function( AppLockError value)?  error,}){
final _that = this;
switch (_that) {
case AppLockInitial() when initial != null:
return initial(_that);case AppLockLoading() when loading != null:
return loading(_that);case AppLockSuccess() when success != null:
return success(_that);case AppLockError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( bool locked)?  success,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AppLockInitial() when initial != null:
return initial();case AppLockLoading() when loading != null:
return loading();case AppLockSuccess() when success != null:
return success(_that.locked);case AppLockError() when error != null:
return error(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( bool locked)  success,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case AppLockInitial():
return initial();case AppLockLoading():
return loading();case AppLockSuccess():
return success(_that.locked);case AppLockError():
return error(_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( bool locked)?  success,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case AppLockInitial() when initial != null:
return initial();case AppLockLoading() when loading != null:
return loading();case AppLockSuccess() when success != null:
return success(_that.locked);case AppLockError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class AppLockInitial implements AppLockState {
  const AppLockInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppLockState.initial()';
}


}




/// @nodoc


class AppLockLoading implements AppLockState {
  const AppLockLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppLockState.loading()';
}


}




/// @nodoc


class AppLockSuccess implements AppLockState {
  const AppLockSuccess({required this.locked});
  

 final  bool locked;

/// Create a copy of AppLockState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLockSuccessCopyWith<AppLockSuccess> get copyWith => _$AppLockSuccessCopyWithImpl<AppLockSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockSuccess&&(identical(other.locked, locked) || other.locked == locked));
}


@override
int get hashCode => Object.hash(runtimeType,locked);

@override
String toString() {
  return 'AppLockState.success(locked: $locked)';
}


}

/// @nodoc
abstract mixin class $AppLockSuccessCopyWith<$Res> implements $AppLockStateCopyWith<$Res> {
  factory $AppLockSuccessCopyWith(AppLockSuccess value, $Res Function(AppLockSuccess) _then) = _$AppLockSuccessCopyWithImpl;
@useResult
$Res call({
 bool locked
});




}
/// @nodoc
class _$AppLockSuccessCopyWithImpl<$Res>
    implements $AppLockSuccessCopyWith<$Res> {
  _$AppLockSuccessCopyWithImpl(this._self, this._then);

  final AppLockSuccess _self;
  final $Res Function(AppLockSuccess) _then;

/// Create a copy of AppLockState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? locked = null,}) {
  return _then(AppLockSuccess(
locked: null == locked ? _self.locked : locked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class AppLockError implements AppLockState {
  const AppLockError({required this.error});
  

 final  String error;

/// Create a copy of AppLockState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLockErrorCopyWith<AppLockError> get copyWith => _$AppLockErrorCopyWithImpl<AppLockError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'AppLockState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $AppLockErrorCopyWith<$Res> implements $AppLockStateCopyWith<$Res> {
  factory $AppLockErrorCopyWith(AppLockError value, $Res Function(AppLockError) _then) = _$AppLockErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$AppLockErrorCopyWithImpl<$Res>
    implements $AppLockErrorCopyWith<$Res> {
  _$AppLockErrorCopyWithImpl(this._self, this._then);

  final AppLockError _self;
  final $Res Function(AppLockError) _then;

/// Create a copy of AppLockState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(AppLockError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
