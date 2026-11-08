// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'widget_picker_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WidgetPickerEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetPickerEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WidgetPickerEvent()';
}


}

/// @nodoc
class $WidgetPickerEventCopyWith<$Res>  {
$WidgetPickerEventCopyWith(WidgetPickerEvent _, $Res Function(WidgetPickerEvent) __);
}


/// Adds pattern-matching-related methods to [WidgetPickerEvent].
extension WidgetPickerEventPatterns on WidgetPickerEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( WidgetPickerStarted value)?  started,TResult Function( WidgetPickerToggled value)?  toggled,TResult Function( WidgetPickerSaved value)?  saved,required TResult orElse(),}){
final _that = this;
switch (_that) {
case WidgetPickerStarted() when started != null:
return started(_that);case WidgetPickerToggled() when toggled != null:
return toggled(_that);case WidgetPickerSaved() when saved != null:
return saved(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( WidgetPickerStarted value)  started,required TResult Function( WidgetPickerToggled value)  toggled,required TResult Function( WidgetPickerSaved value)  saved,}){
final _that = this;
switch (_that) {
case WidgetPickerStarted():
return started(_that);case WidgetPickerToggled():
return toggled(_that);case WidgetPickerSaved():
return saved(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( WidgetPickerStarted value)?  started,TResult? Function( WidgetPickerToggled value)?  toggled,TResult? Function( WidgetPickerSaved value)?  saved,}){
final _that = this;
switch (_that) {
case WidgetPickerStarted() when started != null:
return started(_that);case WidgetPickerToggled() when toggled != null:
return toggled(_that);case WidgetPickerSaved() when saved != null:
return saved(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int widgetId,  bool qrOnly)?  started,TResult Function( int id)?  toggled,TResult Function()?  saved,required TResult orElse(),}) {final _that = this;
switch (_that) {
case WidgetPickerStarted() when started != null:
return started(_that.widgetId,_that.qrOnly);case WidgetPickerToggled() when toggled != null:
return toggled(_that.id);case WidgetPickerSaved() when saved != null:
return saved();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int widgetId,  bool qrOnly)  started,required TResult Function( int id)  toggled,required TResult Function()  saved,}) {final _that = this;
switch (_that) {
case WidgetPickerStarted():
return started(_that.widgetId,_that.qrOnly);case WidgetPickerToggled():
return toggled(_that.id);case WidgetPickerSaved():
return saved();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int widgetId,  bool qrOnly)?  started,TResult? Function( int id)?  toggled,TResult? Function()?  saved,}) {final _that = this;
switch (_that) {
case WidgetPickerStarted() when started != null:
return started(_that.widgetId,_that.qrOnly);case WidgetPickerToggled() when toggled != null:
return toggled(_that.id);case WidgetPickerSaved() when saved != null:
return saved();case _:
  return null;

}
}

}

/// @nodoc


class WidgetPickerStarted implements WidgetPickerEvent {
  const WidgetPickerStarted({required this.widgetId, required this.qrOnly});
  

 final  int widgetId;
 final  bool qrOnly;

/// Create a copy of WidgetPickerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WidgetPickerStartedCopyWith<WidgetPickerStarted> get copyWith => _$WidgetPickerStartedCopyWithImpl<WidgetPickerStarted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetPickerStarted&&(identical(other.widgetId, widgetId) || other.widgetId == widgetId)&&(identical(other.qrOnly, qrOnly) || other.qrOnly == qrOnly));
}


@override
int get hashCode => Object.hash(runtimeType,widgetId,qrOnly);

@override
String toString() {
  return 'WidgetPickerEvent.started(widgetId: $widgetId, qrOnly: $qrOnly)';
}


}

/// @nodoc
abstract mixin class $WidgetPickerStartedCopyWith<$Res> implements $WidgetPickerEventCopyWith<$Res> {
  factory $WidgetPickerStartedCopyWith(WidgetPickerStarted value, $Res Function(WidgetPickerStarted) _then) = _$WidgetPickerStartedCopyWithImpl;
@useResult
$Res call({
 int widgetId, bool qrOnly
});




}
/// @nodoc
class _$WidgetPickerStartedCopyWithImpl<$Res>
    implements $WidgetPickerStartedCopyWith<$Res> {
  _$WidgetPickerStartedCopyWithImpl(this._self, this._then);

  final WidgetPickerStarted _self;
  final $Res Function(WidgetPickerStarted) _then;

/// Create a copy of WidgetPickerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? widgetId = null,Object? qrOnly = null,}) {
  return _then(WidgetPickerStarted(
widgetId: null == widgetId ? _self.widgetId : widgetId // ignore: cast_nullable_to_non_nullable
as int,qrOnly: null == qrOnly ? _self.qrOnly : qrOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class WidgetPickerToggled implements WidgetPickerEvent {
  const WidgetPickerToggled({required this.id});
  

 final  int id;

/// Create a copy of WidgetPickerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WidgetPickerToggledCopyWith<WidgetPickerToggled> get copyWith => _$WidgetPickerToggledCopyWithImpl<WidgetPickerToggled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetPickerToggled&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'WidgetPickerEvent.toggled(id: $id)';
}


}

/// @nodoc
abstract mixin class $WidgetPickerToggledCopyWith<$Res> implements $WidgetPickerEventCopyWith<$Res> {
  factory $WidgetPickerToggledCopyWith(WidgetPickerToggled value, $Res Function(WidgetPickerToggled) _then) = _$WidgetPickerToggledCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$WidgetPickerToggledCopyWithImpl<$Res>
    implements $WidgetPickerToggledCopyWith<$Res> {
  _$WidgetPickerToggledCopyWithImpl(this._self, this._then);

  final WidgetPickerToggled _self;
  final $Res Function(WidgetPickerToggled) _then;

/// Create a copy of WidgetPickerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(WidgetPickerToggled(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class WidgetPickerSaved implements WidgetPickerEvent {
  const WidgetPickerSaved();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetPickerSaved);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'WidgetPickerEvent.saved()';
}


}




// dart format on
