// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'protected_entries_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProtectedEntriesEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProtectedEntriesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProtectedEntriesEvent()';
}


}

/// @nodoc
class $ProtectedEntriesEventCopyWith<$Res>  {
$ProtectedEntriesEventCopyWith(ProtectedEntriesEvent _, $Res Function(ProtectedEntriesEvent) __);
}


/// Adds pattern-matching-related methods to [ProtectedEntriesEvent].
extension ProtectedEntriesEventPatterns on ProtectedEntriesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProtectedEntriesStarted value)?  started,TResult Function( ProtectedEntriesToggled value)?  toggled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProtectedEntriesStarted() when started != null:
return started(_that);case ProtectedEntriesToggled() when toggled != null:
return toggled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProtectedEntriesStarted value)  started,required TResult Function( ProtectedEntriesToggled value)  toggled,}){
final _that = this;
switch (_that) {
case ProtectedEntriesStarted():
return started(_that);case ProtectedEntriesToggled():
return toggled(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProtectedEntriesStarted value)?  started,TResult? Function( ProtectedEntriesToggled value)?  toggled,}){
final _that = this;
switch (_that) {
case ProtectedEntriesStarted() when started != null:
return started(_that);case ProtectedEntriesToggled() when toggled != null:
return toggled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( int id,  bool protected)?  toggled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProtectedEntriesStarted() when started != null:
return started();case ProtectedEntriesToggled() when toggled != null:
return toggled(_that.id,_that.protected);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( int id,  bool protected)  toggled,}) {final _that = this;
switch (_that) {
case ProtectedEntriesStarted():
return started();case ProtectedEntriesToggled():
return toggled(_that.id,_that.protected);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( int id,  bool protected)?  toggled,}) {final _that = this;
switch (_that) {
case ProtectedEntriesStarted() when started != null:
return started();case ProtectedEntriesToggled() when toggled != null:
return toggled(_that.id,_that.protected);case _:
  return null;

}
}

}

/// @nodoc


class ProtectedEntriesStarted implements ProtectedEntriesEvent {
  const ProtectedEntriesStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProtectedEntriesStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProtectedEntriesEvent.started()';
}


}




/// @nodoc


class ProtectedEntriesToggled implements ProtectedEntriesEvent {
  const ProtectedEntriesToggled({required this.id, required this.protected});
  

 final  int id;
 final  bool protected;

/// Create a copy of ProtectedEntriesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProtectedEntriesToggledCopyWith<ProtectedEntriesToggled> get copyWith => _$ProtectedEntriesToggledCopyWithImpl<ProtectedEntriesToggled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProtectedEntriesToggled&&(identical(other.id, id) || other.id == id)&&(identical(other.protected, protected) || other.protected == protected));
}


@override
int get hashCode => Object.hash(runtimeType,id,protected);

@override
String toString() {
  return 'ProtectedEntriesEvent.toggled(id: $id, protected: $protected)';
}


}

/// @nodoc
abstract mixin class $ProtectedEntriesToggledCopyWith<$Res> implements $ProtectedEntriesEventCopyWith<$Res> {
  factory $ProtectedEntriesToggledCopyWith(ProtectedEntriesToggled value, $Res Function(ProtectedEntriesToggled) _then) = _$ProtectedEntriesToggledCopyWithImpl;
@useResult
$Res call({
 int id, bool protected
});




}
/// @nodoc
class _$ProtectedEntriesToggledCopyWithImpl<$Res>
    implements $ProtectedEntriesToggledCopyWith<$Res> {
  _$ProtectedEntriesToggledCopyWithImpl(this._self, this._then);

  final ProtectedEntriesToggled _self;
  final $Res Function(ProtectedEntriesToggled) _then;

/// Create a copy of ProtectedEntriesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? protected = null,}) {
  return _then(ProtectedEntriesToggled(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,protected: null == protected ? _self.protected : protected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
