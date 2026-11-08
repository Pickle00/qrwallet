// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'widget_picker_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WidgetPickerState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetPickerState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WidgetPickerState()';
}


}

/// @nodoc
class $WidgetPickerStateCopyWith<$Res>  {
$WidgetPickerStateCopyWith(WidgetPickerState _, $Res Function(WidgetPickerState) __);
}


/// Adds pattern-matching-related methods to [WidgetPickerState].
extension WidgetPickerStatePatterns on WidgetPickerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( WidgetPickerInitial value)?  initial,TResult Function( WidgetPickerLoading value)?  loading,TResult Function( WidgetPickerSuccess value)?  success,TResult Function( WidgetPickerSavedState value)?  saved,TResult Function( WidgetPickerError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case WidgetPickerInitial() when initial != null:
return initial(_that);case WidgetPickerLoading() when loading != null:
return loading(_that);case WidgetPickerSuccess() when success != null:
return success(_that);case WidgetPickerSavedState() when saved != null:
return saved(_that);case WidgetPickerError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( WidgetPickerInitial value)  initial,required TResult Function( WidgetPickerLoading value)  loading,required TResult Function( WidgetPickerSuccess value)  success,required TResult Function( WidgetPickerSavedState value)  saved,required TResult Function( WidgetPickerError value)  error,}){
final _that = this;
switch (_that) {
case WidgetPickerInitial():
return initial(_that);case WidgetPickerLoading():
return loading(_that);case WidgetPickerSuccess():
return success(_that);case WidgetPickerSavedState():
return saved(_that);case WidgetPickerError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( WidgetPickerInitial value)?  initial,TResult? Function( WidgetPickerLoading value)?  loading,TResult? Function( WidgetPickerSuccess value)?  success,TResult? Function( WidgetPickerSavedState value)?  saved,TResult? Function( WidgetPickerError value)?  error,}){
final _that = this;
switch (_that) {
case WidgetPickerInitial() when initial != null:
return initial(_that);case WidgetPickerLoading() when loading != null:
return loading(_that);case WidgetPickerSuccess() when success != null:
return success(_that);case WidgetPickerSavedState() when saved != null:
return saved(_that);case WidgetPickerError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( int widgetId,  List<EntryModel> candidates,  List<int> selectedIds,  bool canSave)?  success,TResult Function()?  saved,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case WidgetPickerInitial() when initial != null:
return initial();case WidgetPickerLoading() when loading != null:
return loading();case WidgetPickerSuccess() when success != null:
return success(_that.widgetId,_that.candidates,_that.selectedIds,_that.canSave);case WidgetPickerSavedState() when saved != null:
return saved();case WidgetPickerError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( int widgetId,  List<EntryModel> candidates,  List<int> selectedIds,  bool canSave)  success,required TResult Function()  saved,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case WidgetPickerInitial():
return initial();case WidgetPickerLoading():
return loading();case WidgetPickerSuccess():
return success(_that.widgetId,_that.candidates,_that.selectedIds,_that.canSave);case WidgetPickerSavedState():
return saved();case WidgetPickerError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( int widgetId,  List<EntryModel> candidates,  List<int> selectedIds,  bool canSave)?  success,TResult? Function()?  saved,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case WidgetPickerInitial() when initial != null:
return initial();case WidgetPickerLoading() when loading != null:
return loading();case WidgetPickerSuccess() when success != null:
return success(_that.widgetId,_that.candidates,_that.selectedIds,_that.canSave);case WidgetPickerSavedState() when saved != null:
return saved();case WidgetPickerError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class WidgetPickerInitial implements WidgetPickerState {
  const WidgetPickerInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetPickerInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WidgetPickerState.initial()';
}


}




/// @nodoc


class WidgetPickerLoading implements WidgetPickerState {
  const WidgetPickerLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetPickerLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WidgetPickerState.loading()';
}


}




/// @nodoc


class WidgetPickerSuccess implements WidgetPickerState {
  const WidgetPickerSuccess({required this.widgetId, required final  List<EntryModel> candidates, required final  List<int> selectedIds, required this.canSave}): _candidates = candidates,_selectedIds = selectedIds;
  

 final  int widgetId;
/// Entries this widget is able to show.
 final  List<EntryModel> _candidates;
/// Entries this widget is able to show.
 List<EntryModel> get candidates {
  if (_candidates is EqualUnmodifiableListView) return _candidates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_candidates);
}

/// Ids of the candidates that are ticked.
 final  List<int> _selectedIds;
/// Ids of the candidates that are ticked.
 List<int> get selectedIds {
  if (_selectedIds is EqualUnmodifiableListView) return _selectedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedIds);
}

/// True once at least one entry is ticked.
 final  bool canSave;

/// Create a copy of WidgetPickerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WidgetPickerSuccessCopyWith<WidgetPickerSuccess> get copyWith => _$WidgetPickerSuccessCopyWithImpl<WidgetPickerSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetPickerSuccess&&(identical(other.widgetId, widgetId) || other.widgetId == widgetId)&&const DeepCollectionEquality().equals(other._candidates, _candidates)&&const DeepCollectionEquality().equals(other._selectedIds, _selectedIds)&&(identical(other.canSave, canSave) || other.canSave == canSave));
}


@override
int get hashCode => Object.hash(runtimeType,widgetId,const DeepCollectionEquality().hash(_candidates),const DeepCollectionEquality().hash(_selectedIds),canSave);

@override
String toString() {
  return 'WidgetPickerState.success(widgetId: $widgetId, candidates: $candidates, selectedIds: $selectedIds, canSave: $canSave)';
}


}

/// @nodoc
abstract mixin class $WidgetPickerSuccessCopyWith<$Res> implements $WidgetPickerStateCopyWith<$Res> {
  factory $WidgetPickerSuccessCopyWith(WidgetPickerSuccess value, $Res Function(WidgetPickerSuccess) _then) = _$WidgetPickerSuccessCopyWithImpl;
@useResult
$Res call({
 int widgetId, List<EntryModel> candidates, List<int> selectedIds, bool canSave
});




}
/// @nodoc
class _$WidgetPickerSuccessCopyWithImpl<$Res>
    implements $WidgetPickerSuccessCopyWith<$Res> {
  _$WidgetPickerSuccessCopyWithImpl(this._self, this._then);

  final WidgetPickerSuccess _self;
  final $Res Function(WidgetPickerSuccess) _then;

/// Create a copy of WidgetPickerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? widgetId = null,Object? candidates = null,Object? selectedIds = null,Object? canSave = null,}) {
  return _then(WidgetPickerSuccess(
widgetId: null == widgetId ? _self.widgetId : widgetId // ignore: cast_nullable_to_non_nullable
as int,candidates: null == candidates ? _self._candidates : candidates // ignore: cast_nullable_to_non_nullable
as List<EntryModel>,selectedIds: null == selectedIds ? _self._selectedIds : selectedIds // ignore: cast_nullable_to_non_nullable
as List<int>,canSave: null == canSave ? _self.canSave : canSave // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class WidgetPickerSavedState implements WidgetPickerState {
  const WidgetPickerSavedState();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetPickerSavedState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WidgetPickerState.saved()';
}


}




/// @nodoc


class WidgetPickerError implements WidgetPickerState {
  const WidgetPickerError({required this.error});
  

 final  String error;

/// Create a copy of WidgetPickerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WidgetPickerErrorCopyWith<WidgetPickerError> get copyWith => _$WidgetPickerErrorCopyWithImpl<WidgetPickerError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetPickerError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'WidgetPickerState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $WidgetPickerErrorCopyWith<$Res> implements $WidgetPickerStateCopyWith<$Res> {
  factory $WidgetPickerErrorCopyWith(WidgetPickerError value, $Res Function(WidgetPickerError) _then) = _$WidgetPickerErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$WidgetPickerErrorCopyWithImpl<$Res>
    implements $WidgetPickerErrorCopyWith<$Res> {
  _$WidgetPickerErrorCopyWithImpl(this._self, this._then);

  final WidgetPickerError _self;
  final $Res Function(WidgetPickerError) _then;

/// Create a copy of WidgetPickerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(WidgetPickerError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
