// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'entry_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EntryFormState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryFormState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EntryFormState()';
}


}

/// @nodoc
class $EntryFormStateCopyWith<$Res>  {
$EntryFormStateCopyWith(EntryFormState _, $Res Function(EntryFormState) __);
}


/// Adds pattern-matching-related methods to [EntryFormState].
extension EntryFormStatePatterns on EntryFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EntryFormInitial value)?  initial,TResult Function( EntryFormLoading value)?  loading,TResult Function( EntryFormSuccess value)?  success,TResult Function( EntryFormSaved value)?  saved,TResult Function( EntryFormError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EntryFormInitial() when initial != null:
return initial(_that);case EntryFormLoading() when loading != null:
return loading(_that);case EntryFormSuccess() when success != null:
return success(_that);case EntryFormSaved() when saved != null:
return saved(_that);case EntryFormError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EntryFormInitial value)  initial,required TResult Function( EntryFormLoading value)  loading,required TResult Function( EntryFormSuccess value)  success,required TResult Function( EntryFormSaved value)  saved,required TResult Function( EntryFormError value)  error,}){
final _that = this;
switch (_that) {
case EntryFormInitial():
return initial(_that);case EntryFormLoading():
return loading(_that);case EntryFormSuccess():
return success(_that);case EntryFormSaved():
return saved(_that);case EntryFormError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EntryFormInitial value)?  initial,TResult? Function( EntryFormLoading value)?  loading,TResult? Function( EntryFormSuccess value)?  success,TResult? Function( EntryFormSaved value)?  saved,TResult? Function( EntryFormError value)?  error,}){
final _that = this;
switch (_that) {
case EntryFormInitial() when initial != null:
return initial(_that);case EntryFormLoading() when loading != null:
return loading(_that);case EntryFormSuccess() when success != null:
return success(_that);case EntryFormSaved() when saved != null:
return saved(_that);case EntryFormError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( EntryDraftModel draft,  bool canSave)?  success,TResult Function()?  saved,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EntryFormInitial() when initial != null:
return initial();case EntryFormLoading() when loading != null:
return loading();case EntryFormSuccess() when success != null:
return success(_that.draft,_that.canSave);case EntryFormSaved() when saved != null:
return saved();case EntryFormError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( EntryDraftModel draft,  bool canSave)  success,required TResult Function()  saved,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case EntryFormInitial():
return initial();case EntryFormLoading():
return loading();case EntryFormSuccess():
return success(_that.draft,_that.canSave);case EntryFormSaved():
return saved();case EntryFormError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( EntryDraftModel draft,  bool canSave)?  success,TResult? Function()?  saved,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case EntryFormInitial() when initial != null:
return initial();case EntryFormLoading() when loading != null:
return loading();case EntryFormSuccess() when success != null:
return success(_that.draft,_that.canSave);case EntryFormSaved() when saved != null:
return saved();case EntryFormError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class EntryFormInitial implements EntryFormState {
  const EntryFormInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryFormInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EntryFormState.initial()';
}


}




/// @nodoc


class EntryFormLoading implements EntryFormState {
  const EntryFormLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryFormLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EntryFormState.loading()';
}


}




/// @nodoc


class EntryFormSuccess implements EntryFormState {
  const EntryFormSuccess({required this.draft, required this.canSave});
  

 final  EntryDraftModel draft;
 final  bool canSave;

/// Create a copy of EntryFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryFormSuccessCopyWith<EntryFormSuccess> get copyWith => _$EntryFormSuccessCopyWithImpl<EntryFormSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryFormSuccess&&(identical(other.draft, draft) || other.draft == draft)&&(identical(other.canSave, canSave) || other.canSave == canSave));
}


@override
int get hashCode => Object.hash(runtimeType,draft,canSave);

@override
String toString() {
  return 'EntryFormState.success(draft: $draft, canSave: $canSave)';
}


}

/// @nodoc
abstract mixin class $EntryFormSuccessCopyWith<$Res> implements $EntryFormStateCopyWith<$Res> {
  factory $EntryFormSuccessCopyWith(EntryFormSuccess value, $Res Function(EntryFormSuccess) _then) = _$EntryFormSuccessCopyWithImpl;
@useResult
$Res call({
 EntryDraftModel draft, bool canSave
});


$EntryDraftModelCopyWith<$Res> get draft;

}
/// @nodoc
class _$EntryFormSuccessCopyWithImpl<$Res>
    implements $EntryFormSuccessCopyWith<$Res> {
  _$EntryFormSuccessCopyWithImpl(this._self, this._then);

  final EntryFormSuccess _self;
  final $Res Function(EntryFormSuccess) _then;

/// Create a copy of EntryFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? draft = null,Object? canSave = null,}) {
  return _then(EntryFormSuccess(
draft: null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as EntryDraftModel,canSave: null == canSave ? _self.canSave : canSave // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of EntryFormState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryDraftModelCopyWith<$Res> get draft {
  
  return $EntryDraftModelCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

/// @nodoc


class EntryFormSaved implements EntryFormState {
  const EntryFormSaved();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryFormSaved);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EntryFormState.saved()';
}


}




/// @nodoc


class EntryFormError implements EntryFormState {
  const EntryFormError({required this.error});
  

 final  String error;

/// Create a copy of EntryFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryFormErrorCopyWith<EntryFormError> get copyWith => _$EntryFormErrorCopyWithImpl<EntryFormError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryFormError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'EntryFormState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $EntryFormErrorCopyWith<$Res> implements $EntryFormStateCopyWith<$Res> {
  factory $EntryFormErrorCopyWith(EntryFormError value, $Res Function(EntryFormError) _then) = _$EntryFormErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$EntryFormErrorCopyWithImpl<$Res>
    implements $EntryFormErrorCopyWith<$Res> {
  _$EntryFormErrorCopyWithImpl(this._self, this._then);

  final EntryFormError _self;
  final $Res Function(EntryFormError) _then;

/// Create a copy of EntryFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(EntryFormError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
