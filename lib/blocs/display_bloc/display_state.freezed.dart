// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'display_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DisplayState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DisplayState()';
}


}

/// @nodoc
class $DisplayStateCopyWith<$Res>  {
$DisplayStateCopyWith(DisplayState _, $Res Function(DisplayState) __);
}


/// Adds pattern-matching-related methods to [DisplayState].
extension DisplayStatePatterns on DisplayState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DisplayInitial value)?  initial,TResult Function( DisplayLoading value)?  loading,TResult Function( DisplaySuccess value)?  success,TResult Function( DisplayLocked value)?  locked,TResult Function( DisplayDeleted value)?  deleted,TResult Function( DisplayError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DisplayInitial() when initial != null:
return initial(_that);case DisplayLoading() when loading != null:
return loading(_that);case DisplaySuccess() when success != null:
return success(_that);case DisplayLocked() when locked != null:
return locked(_that);case DisplayDeleted() when deleted != null:
return deleted(_that);case DisplayError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DisplayInitial value)  initial,required TResult Function( DisplayLoading value)  loading,required TResult Function( DisplaySuccess value)  success,required TResult Function( DisplayLocked value)  locked,required TResult Function( DisplayDeleted value)  deleted,required TResult Function( DisplayError value)  error,}){
final _that = this;
switch (_that) {
case DisplayInitial():
return initial(_that);case DisplayLoading():
return loading(_that);case DisplaySuccess():
return success(_that);case DisplayLocked():
return locked(_that);case DisplayDeleted():
return deleted(_that);case DisplayError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DisplayInitial value)?  initial,TResult? Function( DisplayLoading value)?  loading,TResult? Function( DisplaySuccess value)?  success,TResult? Function( DisplayLocked value)?  locked,TResult? Function( DisplayDeleted value)?  deleted,TResult? Function( DisplayError value)?  error,}){
final _that = this;
switch (_that) {
case DisplayInitial() when initial != null:
return initial(_that);case DisplayLoading() when loading != null:
return loading(_that);case DisplaySuccess() when success != null:
return success(_that);case DisplayLocked() when locked != null:
return locked(_that);case DisplayDeleted() when deleted != null:
return deleted(_that);case DisplayError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( EntryModel entry,  DisplayNotice? notice)?  success,TResult Function( EntryModel entry)?  locked,TResult Function()?  deleted,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DisplayInitial() when initial != null:
return initial();case DisplayLoading() when loading != null:
return loading();case DisplaySuccess() when success != null:
return success(_that.entry,_that.notice);case DisplayLocked() when locked != null:
return locked(_that.entry);case DisplayDeleted() when deleted != null:
return deleted();case DisplayError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( EntryModel entry,  DisplayNotice? notice)  success,required TResult Function( EntryModel entry)  locked,required TResult Function()  deleted,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case DisplayInitial():
return initial();case DisplayLoading():
return loading();case DisplaySuccess():
return success(_that.entry,_that.notice);case DisplayLocked():
return locked(_that.entry);case DisplayDeleted():
return deleted();case DisplayError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( EntryModel entry,  DisplayNotice? notice)?  success,TResult? Function( EntryModel entry)?  locked,TResult? Function()?  deleted,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case DisplayInitial() when initial != null:
return initial();case DisplayLoading() when loading != null:
return loading();case DisplaySuccess() when success != null:
return success(_that.entry,_that.notice);case DisplayLocked() when locked != null:
return locked(_that.entry);case DisplayDeleted() when deleted != null:
return deleted();case DisplayError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class DisplayInitial implements DisplayState {
  const DisplayInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DisplayState.initial()';
}


}




/// @nodoc


class DisplayLoading implements DisplayState {
  const DisplayLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DisplayState.loading()';
}


}




/// @nodoc


class DisplaySuccess implements DisplayState {
  const DisplaySuccess({required this.entry, this.notice});
  

 final  EntryModel entry;
 final  DisplayNotice? notice;

/// Create a copy of DisplayState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisplaySuccessCopyWith<DisplaySuccess> get copyWith => _$DisplaySuccessCopyWithImpl<DisplaySuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplaySuccess&&(identical(other.entry, entry) || other.entry == entry)&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode => Object.hash(runtimeType,entry,notice);

@override
String toString() {
  return 'DisplayState.success(entry: $entry, notice: $notice)';
}


}

/// @nodoc
abstract mixin class $DisplaySuccessCopyWith<$Res> implements $DisplayStateCopyWith<$Res> {
  factory $DisplaySuccessCopyWith(DisplaySuccess value, $Res Function(DisplaySuccess) _then) = _$DisplaySuccessCopyWithImpl;
@useResult
$Res call({
 EntryModel entry, DisplayNotice? notice
});


$EntryModelCopyWith<$Res> get entry;

}
/// @nodoc
class _$DisplaySuccessCopyWithImpl<$Res>
    implements $DisplaySuccessCopyWith<$Res> {
  _$DisplaySuccessCopyWithImpl(this._self, this._then);

  final DisplaySuccess _self;
  final $Res Function(DisplaySuccess) _then;

/// Create a copy of DisplayState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entry = null,Object? notice = freezed,}) {
  return _then(DisplaySuccess(
entry: null == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as EntryModel,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as DisplayNotice?,
  ));
}

/// Create a copy of DisplayState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryModelCopyWith<$Res> get entry {
  
  return $EntryModelCopyWith<$Res>(_self.entry, (value) {
    return _then(_self.copyWith(entry: value));
  });
}
}

/// @nodoc


class DisplayLocked implements DisplayState {
  const DisplayLocked({required this.entry});
  

 final  EntryModel entry;

/// Create a copy of DisplayState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisplayLockedCopyWith<DisplayLocked> get copyWith => _$DisplayLockedCopyWithImpl<DisplayLocked>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayLocked&&(identical(other.entry, entry) || other.entry == entry));
}


@override
int get hashCode => Object.hash(runtimeType,entry);

@override
String toString() {
  return 'DisplayState.locked(entry: $entry)';
}


}

/// @nodoc
abstract mixin class $DisplayLockedCopyWith<$Res> implements $DisplayStateCopyWith<$Res> {
  factory $DisplayLockedCopyWith(DisplayLocked value, $Res Function(DisplayLocked) _then) = _$DisplayLockedCopyWithImpl;
@useResult
$Res call({
 EntryModel entry
});


$EntryModelCopyWith<$Res> get entry;

}
/// @nodoc
class _$DisplayLockedCopyWithImpl<$Res>
    implements $DisplayLockedCopyWith<$Res> {
  _$DisplayLockedCopyWithImpl(this._self, this._then);

  final DisplayLocked _self;
  final $Res Function(DisplayLocked) _then;

/// Create a copy of DisplayState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entry = null,}) {
  return _then(DisplayLocked(
entry: null == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as EntryModel,
  ));
}

/// Create a copy of DisplayState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryModelCopyWith<$Res> get entry {
  
  return $EntryModelCopyWith<$Res>(_self.entry, (value) {
    return _then(_self.copyWith(entry: value));
  });
}
}

/// @nodoc


class DisplayDeleted implements DisplayState {
  const DisplayDeleted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayDeleted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DisplayState.deleted()';
}


}




/// @nodoc


class DisplayError implements DisplayState {
  const DisplayError({required this.error});
  

 final  String error;

/// Create a copy of DisplayState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisplayErrorCopyWith<DisplayError> get copyWith => _$DisplayErrorCopyWithImpl<DisplayError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'DisplayState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $DisplayErrorCopyWith<$Res> implements $DisplayStateCopyWith<$Res> {
  factory $DisplayErrorCopyWith(DisplayError value, $Res Function(DisplayError) _then) = _$DisplayErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$DisplayErrorCopyWithImpl<$Res>
    implements $DisplayErrorCopyWith<$Res> {
  _$DisplayErrorCopyWithImpl(this._self, this._then);

  final DisplayError _self;
  final $Res Function(DisplayError) _then;

/// Create a copy of DisplayState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(DisplayError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
