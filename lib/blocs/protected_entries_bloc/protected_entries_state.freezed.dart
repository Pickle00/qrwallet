// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'protected_entries_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProtectedEntriesState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProtectedEntriesState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProtectedEntriesState()';
}


}

/// @nodoc
class $ProtectedEntriesStateCopyWith<$Res>  {
$ProtectedEntriesStateCopyWith(ProtectedEntriesState _, $Res Function(ProtectedEntriesState) __);
}


/// Adds pattern-matching-related methods to [ProtectedEntriesState].
extension ProtectedEntriesStatePatterns on ProtectedEntriesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProtectedEntriesInitial value)?  initial,TResult Function( ProtectedEntriesLoading value)?  loading,TResult Function( ProtectedEntriesSuccess value)?  success,TResult Function( ProtectedEntriesError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProtectedEntriesInitial() when initial != null:
return initial(_that);case ProtectedEntriesLoading() when loading != null:
return loading(_that);case ProtectedEntriesSuccess() when success != null:
return success(_that);case ProtectedEntriesError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProtectedEntriesInitial value)  initial,required TResult Function( ProtectedEntriesLoading value)  loading,required TResult Function( ProtectedEntriesSuccess value)  success,required TResult Function( ProtectedEntriesError value)  error,}){
final _that = this;
switch (_that) {
case ProtectedEntriesInitial():
return initial(_that);case ProtectedEntriesLoading():
return loading(_that);case ProtectedEntriesSuccess():
return success(_that);case ProtectedEntriesError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProtectedEntriesInitial value)?  initial,TResult? Function( ProtectedEntriesLoading value)?  loading,TResult? Function( ProtectedEntriesSuccess value)?  success,TResult? Function( ProtectedEntriesError value)?  error,}){
final _that = this;
switch (_that) {
case ProtectedEntriesInitial() when initial != null:
return initial(_that);case ProtectedEntriesLoading() when loading != null:
return loading(_that);case ProtectedEntriesSuccess() when success != null:
return success(_that);case ProtectedEntriesError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<EntryModel> entries)?  success,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProtectedEntriesInitial() when initial != null:
return initial();case ProtectedEntriesLoading() when loading != null:
return loading();case ProtectedEntriesSuccess() when success != null:
return success(_that.entries);case ProtectedEntriesError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<EntryModel> entries)  success,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case ProtectedEntriesInitial():
return initial();case ProtectedEntriesLoading():
return loading();case ProtectedEntriesSuccess():
return success(_that.entries);case ProtectedEntriesError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<EntryModel> entries)?  success,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case ProtectedEntriesInitial() when initial != null:
return initial();case ProtectedEntriesLoading() when loading != null:
return loading();case ProtectedEntriesSuccess() when success != null:
return success(_that.entries);case ProtectedEntriesError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class ProtectedEntriesInitial implements ProtectedEntriesState {
  const ProtectedEntriesInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProtectedEntriesInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProtectedEntriesState.initial()';
}


}




/// @nodoc


class ProtectedEntriesLoading implements ProtectedEntriesState {
  const ProtectedEntriesLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProtectedEntriesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProtectedEntriesState.loading()';
}


}




/// @nodoc


class ProtectedEntriesSuccess implements ProtectedEntriesState {
  const ProtectedEntriesSuccess({required final  List<EntryModel> entries}): _entries = entries;
  

 final  List<EntryModel> _entries;
 List<EntryModel> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}


/// Create a copy of ProtectedEntriesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProtectedEntriesSuccessCopyWith<ProtectedEntriesSuccess> get copyWith => _$ProtectedEntriesSuccessCopyWithImpl<ProtectedEntriesSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProtectedEntriesSuccess&&const DeepCollectionEquality().equals(other._entries, _entries));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_entries));

@override
String toString() {
  return 'ProtectedEntriesState.success(entries: $entries)';
}


}

/// @nodoc
abstract mixin class $ProtectedEntriesSuccessCopyWith<$Res> implements $ProtectedEntriesStateCopyWith<$Res> {
  factory $ProtectedEntriesSuccessCopyWith(ProtectedEntriesSuccess value, $Res Function(ProtectedEntriesSuccess) _then) = _$ProtectedEntriesSuccessCopyWithImpl;
@useResult
$Res call({
 List<EntryModel> entries
});




}
/// @nodoc
class _$ProtectedEntriesSuccessCopyWithImpl<$Res>
    implements $ProtectedEntriesSuccessCopyWith<$Res> {
  _$ProtectedEntriesSuccessCopyWithImpl(this._self, this._then);

  final ProtectedEntriesSuccess _self;
  final $Res Function(ProtectedEntriesSuccess) _then;

/// Create a copy of ProtectedEntriesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entries = null,}) {
  return _then(ProtectedEntriesSuccess(
entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<EntryModel>,
  ));
}


}

/// @nodoc


class ProtectedEntriesError implements ProtectedEntriesState {
  const ProtectedEntriesError({required this.error});
  

 final  String error;

/// Create a copy of ProtectedEntriesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProtectedEntriesErrorCopyWith<ProtectedEntriesError> get copyWith => _$ProtectedEntriesErrorCopyWithImpl<ProtectedEntriesError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProtectedEntriesError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'ProtectedEntriesState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $ProtectedEntriesErrorCopyWith<$Res> implements $ProtectedEntriesStateCopyWith<$Res> {
  factory $ProtectedEntriesErrorCopyWith(ProtectedEntriesError value, $Res Function(ProtectedEntriesError) _then) = _$ProtectedEntriesErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$ProtectedEntriesErrorCopyWithImpl<$Res>
    implements $ProtectedEntriesErrorCopyWith<$Res> {
  _$ProtectedEntriesErrorCopyWithImpl(this._self, this._then);

  final ProtectedEntriesError _self;
  final $Res Function(ProtectedEntriesError) _then;

/// Create a copy of ProtectedEntriesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(ProtectedEntriesError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
