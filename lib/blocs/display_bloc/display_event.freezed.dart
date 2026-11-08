// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'display_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DisplayEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DisplayEvent()';
}


}

/// @nodoc
class $DisplayEventCopyWith<$Res>  {
$DisplayEventCopyWith(DisplayEvent _, $Res Function(DisplayEvent) __);
}


/// Adds pattern-matching-related methods to [DisplayEvent].
extension DisplayEventPatterns on DisplayEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DisplayStarted value)?  started,TResult Function( DisplayUnlockRequested value)?  unlockRequested,TResult Function( DisplayCopyRequested value)?  copyRequested,TResult Function( DisplayShareRequested value)?  shareRequested,TResult Function( DisplayPinToggled value)?  pinToggled,TResult Function( DisplayDeleteRequested value)?  deleteRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DisplayStarted() when started != null:
return started(_that);case DisplayUnlockRequested() when unlockRequested != null:
return unlockRequested(_that);case DisplayCopyRequested() when copyRequested != null:
return copyRequested(_that);case DisplayShareRequested() when shareRequested != null:
return shareRequested(_that);case DisplayPinToggled() when pinToggled != null:
return pinToggled(_that);case DisplayDeleteRequested() when deleteRequested != null:
return deleteRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DisplayStarted value)  started,required TResult Function( DisplayUnlockRequested value)  unlockRequested,required TResult Function( DisplayCopyRequested value)  copyRequested,required TResult Function( DisplayShareRequested value)  shareRequested,required TResult Function( DisplayPinToggled value)  pinToggled,required TResult Function( DisplayDeleteRequested value)  deleteRequested,}){
final _that = this;
switch (_that) {
case DisplayStarted():
return started(_that);case DisplayUnlockRequested():
return unlockRequested(_that);case DisplayCopyRequested():
return copyRequested(_that);case DisplayShareRequested():
return shareRequested(_that);case DisplayPinToggled():
return pinToggled(_that);case DisplayDeleteRequested():
return deleteRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DisplayStarted value)?  started,TResult? Function( DisplayUnlockRequested value)?  unlockRequested,TResult? Function( DisplayCopyRequested value)?  copyRequested,TResult? Function( DisplayShareRequested value)?  shareRequested,TResult? Function( DisplayPinToggled value)?  pinToggled,TResult? Function( DisplayDeleteRequested value)?  deleteRequested,}){
final _that = this;
switch (_that) {
case DisplayStarted() when started != null:
return started(_that);case DisplayUnlockRequested() when unlockRequested != null:
return unlockRequested(_that);case DisplayCopyRequested() when copyRequested != null:
return copyRequested(_that);case DisplayShareRequested() when shareRequested != null:
return shareRequested(_that);case DisplayPinToggled() when pinToggled != null:
return pinToggled(_that);case DisplayDeleteRequested() when deleteRequested != null:
return deleteRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int id)?  started,TResult Function()?  unlockRequested,TResult Function()?  copyRequested,TResult Function()?  shareRequested,TResult Function()?  pinToggled,TResult Function()?  deleteRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DisplayStarted() when started != null:
return started(_that.id);case DisplayUnlockRequested() when unlockRequested != null:
return unlockRequested();case DisplayCopyRequested() when copyRequested != null:
return copyRequested();case DisplayShareRequested() when shareRequested != null:
return shareRequested();case DisplayPinToggled() when pinToggled != null:
return pinToggled();case DisplayDeleteRequested() when deleteRequested != null:
return deleteRequested();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int id)  started,required TResult Function()  unlockRequested,required TResult Function()  copyRequested,required TResult Function()  shareRequested,required TResult Function()  pinToggled,required TResult Function()  deleteRequested,}) {final _that = this;
switch (_that) {
case DisplayStarted():
return started(_that.id);case DisplayUnlockRequested():
return unlockRequested();case DisplayCopyRequested():
return copyRequested();case DisplayShareRequested():
return shareRequested();case DisplayPinToggled():
return pinToggled();case DisplayDeleteRequested():
return deleteRequested();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int id)?  started,TResult? Function()?  unlockRequested,TResult? Function()?  copyRequested,TResult? Function()?  shareRequested,TResult? Function()?  pinToggled,TResult? Function()?  deleteRequested,}) {final _that = this;
switch (_that) {
case DisplayStarted() when started != null:
return started(_that.id);case DisplayUnlockRequested() when unlockRequested != null:
return unlockRequested();case DisplayCopyRequested() when copyRequested != null:
return copyRequested();case DisplayShareRequested() when shareRequested != null:
return shareRequested();case DisplayPinToggled() when pinToggled != null:
return pinToggled();case DisplayDeleteRequested() when deleteRequested != null:
return deleteRequested();case _:
  return null;

}
}

}

/// @nodoc


class DisplayStarted implements DisplayEvent {
  const DisplayStarted({required this.id});
  

 final  int id;

/// Create a copy of DisplayEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisplayStartedCopyWith<DisplayStarted> get copyWith => _$DisplayStartedCopyWithImpl<DisplayStarted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayStarted&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'DisplayEvent.started(id: $id)';
}


}

/// @nodoc
abstract mixin class $DisplayStartedCopyWith<$Res> implements $DisplayEventCopyWith<$Res> {
  factory $DisplayStartedCopyWith(DisplayStarted value, $Res Function(DisplayStarted) _then) = _$DisplayStartedCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$DisplayStartedCopyWithImpl<$Res>
    implements $DisplayStartedCopyWith<$Res> {
  _$DisplayStartedCopyWithImpl(this._self, this._then);

  final DisplayStarted _self;
  final $Res Function(DisplayStarted) _then;

/// Create a copy of DisplayEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DisplayStarted(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class DisplayUnlockRequested implements DisplayEvent {
  const DisplayUnlockRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayUnlockRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DisplayEvent.unlockRequested()';
}


}




/// @nodoc


class DisplayCopyRequested implements DisplayEvent {
  const DisplayCopyRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayCopyRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DisplayEvent.copyRequested()';
}


}




/// @nodoc


class DisplayShareRequested implements DisplayEvent {
  const DisplayShareRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayShareRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DisplayEvent.shareRequested()';
}


}




/// @nodoc


class DisplayPinToggled implements DisplayEvent {
  const DisplayPinToggled();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayPinToggled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DisplayEvent.pinToggled()';
}


}




/// @nodoc


class DisplayDeleteRequested implements DisplayEvent {
  const DisplayDeleteRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayDeleteRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DisplayEvent.deleteRequested()';
}


}




// dart format on
