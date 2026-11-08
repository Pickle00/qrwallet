// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scan_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScanEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScanEvent()';
}


}

/// @nodoc
class $ScanEventCopyWith<$Res>  {
$ScanEventCopyWith(ScanEvent _, $Res Function(ScanEvent) __);
}


/// Adds pattern-matching-related methods to [ScanEvent].
extension ScanEventPatterns on ScanEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ScanQrDetected value)?  qrDetected,TResult Function( ScanGalleryRequested value)?  galleryRequested,TResult Function( ScanReset value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ScanQrDetected() when qrDetected != null:
return qrDetected(_that);case ScanGalleryRequested() when galleryRequested != null:
return galleryRequested(_that);case ScanReset() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ScanQrDetected value)  qrDetected,required TResult Function( ScanGalleryRequested value)  galleryRequested,required TResult Function( ScanReset value)  reset,}){
final _that = this;
switch (_that) {
case ScanQrDetected():
return qrDetected(_that);case ScanGalleryRequested():
return galleryRequested(_that);case ScanReset():
return reset(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ScanQrDetected value)?  qrDetected,TResult? Function( ScanGalleryRequested value)?  galleryRequested,TResult? Function( ScanReset value)?  reset,}){
final _that = this;
switch (_that) {
case ScanQrDetected() when qrDetected != null:
return qrDetected(_that);case ScanGalleryRequested() when galleryRequested != null:
return galleryRequested(_that);case ScanReset() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String raw)?  qrDetected,TResult Function()?  galleryRequested,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ScanQrDetected() when qrDetected != null:
return qrDetected(_that.raw);case ScanGalleryRequested() when galleryRequested != null:
return galleryRequested();case ScanReset() when reset != null:
return reset();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String raw)  qrDetected,required TResult Function()  galleryRequested,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case ScanQrDetected():
return qrDetected(_that.raw);case ScanGalleryRequested():
return galleryRequested();case ScanReset():
return reset();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String raw)?  qrDetected,TResult? Function()?  galleryRequested,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case ScanQrDetected() when qrDetected != null:
return qrDetected(_that.raw);case ScanGalleryRequested() when galleryRequested != null:
return galleryRequested();case ScanReset() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class ScanQrDetected implements ScanEvent {
  const ScanQrDetected({required this.raw});
  

 final  String raw;

/// Create a copy of ScanEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScanQrDetectedCopyWith<ScanQrDetected> get copyWith => _$ScanQrDetectedCopyWithImpl<ScanQrDetected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanQrDetected&&(identical(other.raw, raw) || other.raw == raw));
}


@override
int get hashCode => Object.hash(runtimeType,raw);

@override
String toString() {
  return 'ScanEvent.qrDetected(raw: $raw)';
}


}

/// @nodoc
abstract mixin class $ScanQrDetectedCopyWith<$Res> implements $ScanEventCopyWith<$Res> {
  factory $ScanQrDetectedCopyWith(ScanQrDetected value, $Res Function(ScanQrDetected) _then) = _$ScanQrDetectedCopyWithImpl;
@useResult
$Res call({
 String raw
});




}
/// @nodoc
class _$ScanQrDetectedCopyWithImpl<$Res>
    implements $ScanQrDetectedCopyWith<$Res> {
  _$ScanQrDetectedCopyWithImpl(this._self, this._then);

  final ScanQrDetected _self;
  final $Res Function(ScanQrDetected) _then;

/// Create a copy of ScanEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? raw = null,}) {
  return _then(ScanQrDetected(
raw: null == raw ? _self.raw : raw // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ScanGalleryRequested implements ScanEvent {
  const ScanGalleryRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanGalleryRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScanEvent.galleryRequested()';
}


}




/// @nodoc


class ScanReset implements ScanEvent {
  const ScanReset();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScanReset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ScanEvent.reset()';
}


}




// dart format on
