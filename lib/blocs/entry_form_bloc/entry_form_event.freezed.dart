// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'entry_form_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EntryFormEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryFormEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EntryFormEvent()';
}


}

/// @nodoc
class $EntryFormEventCopyWith<$Res>  {
$EntryFormEventCopyWith(EntryFormEvent _, $Res Function(EntryFormEvent) __);
}


/// Adds pattern-matching-related methods to [EntryFormEvent].
extension EntryFormEventPatterns on EntryFormEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EntryFormStarted value)?  started,TResult Function( EntryFormNameChanged value)?  nameChanged,TResult Function( EntryFormPayloadChanged value)?  payloadChanged,TResult Function( EntryFormEmojiChanged value)?  emojiChanged,TResult Function( EntryFormColorChanged value)?  colorChanged,TResult Function( EntryFormGroupChanged value)?  groupChanged,TResult Function( EntryFormPinnedChanged value)?  pinnedChanged,TResult Function( EntryFormPasteRequested value)?  pasteRequested,TResult Function( EntryFormSubmitted value)?  submitted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EntryFormStarted() when started != null:
return started(_that);case EntryFormNameChanged() when nameChanged != null:
return nameChanged(_that);case EntryFormPayloadChanged() when payloadChanged != null:
return payloadChanged(_that);case EntryFormEmojiChanged() when emojiChanged != null:
return emojiChanged(_that);case EntryFormColorChanged() when colorChanged != null:
return colorChanged(_that);case EntryFormGroupChanged() when groupChanged != null:
return groupChanged(_that);case EntryFormPinnedChanged() when pinnedChanged != null:
return pinnedChanged(_that);case EntryFormPasteRequested() when pasteRequested != null:
return pasteRequested(_that);case EntryFormSubmitted() when submitted != null:
return submitted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EntryFormStarted value)  started,required TResult Function( EntryFormNameChanged value)  nameChanged,required TResult Function( EntryFormPayloadChanged value)  payloadChanged,required TResult Function( EntryFormEmojiChanged value)  emojiChanged,required TResult Function( EntryFormColorChanged value)  colorChanged,required TResult Function( EntryFormGroupChanged value)  groupChanged,required TResult Function( EntryFormPinnedChanged value)  pinnedChanged,required TResult Function( EntryFormPasteRequested value)  pasteRequested,required TResult Function( EntryFormSubmitted value)  submitted,}){
final _that = this;
switch (_that) {
case EntryFormStarted():
return started(_that);case EntryFormNameChanged():
return nameChanged(_that);case EntryFormPayloadChanged():
return payloadChanged(_that);case EntryFormEmojiChanged():
return emojiChanged(_that);case EntryFormColorChanged():
return colorChanged(_that);case EntryFormGroupChanged():
return groupChanged(_that);case EntryFormPinnedChanged():
return pinnedChanged(_that);case EntryFormPasteRequested():
return pasteRequested(_that);case EntryFormSubmitted():
return submitted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EntryFormStarted value)?  started,TResult? Function( EntryFormNameChanged value)?  nameChanged,TResult? Function( EntryFormPayloadChanged value)?  payloadChanged,TResult? Function( EntryFormEmojiChanged value)?  emojiChanged,TResult? Function( EntryFormColorChanged value)?  colorChanged,TResult? Function( EntryFormGroupChanged value)?  groupChanged,TResult? Function( EntryFormPinnedChanged value)?  pinnedChanged,TResult? Function( EntryFormPasteRequested value)?  pasteRequested,TResult? Function( EntryFormSubmitted value)?  submitted,}){
final _that = this;
switch (_that) {
case EntryFormStarted() when started != null:
return started(_that);case EntryFormNameChanged() when nameChanged != null:
return nameChanged(_that);case EntryFormPayloadChanged() when payloadChanged != null:
return payloadChanged(_that);case EntryFormEmojiChanged() when emojiChanged != null:
return emojiChanged(_that);case EntryFormColorChanged() when colorChanged != null:
return colorChanged(_that);case EntryFormGroupChanged() when groupChanged != null:
return groupChanged(_that);case EntryFormPinnedChanged() when pinnedChanged != null:
return pinnedChanged(_that);case EntryFormPasteRequested() when pasteRequested != null:
return pasteRequested(_that);case EntryFormSubmitted() when submitted != null:
return submitted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( EntryKind kind,  String? payload,  EntryModel? existing)?  started,TResult Function( String name)?  nameChanged,TResult Function( String payload)?  payloadChanged,TResult Function( String? emoji)?  emojiChanged,TResult Function( EntryColor color)?  colorChanged,TResult Function( EntryGroup group)?  groupChanged,TResult Function( bool pinned)?  pinnedChanged,TResult Function()?  pasteRequested,TResult Function()?  submitted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EntryFormStarted() when started != null:
return started(_that.kind,_that.payload,_that.existing);case EntryFormNameChanged() when nameChanged != null:
return nameChanged(_that.name);case EntryFormPayloadChanged() when payloadChanged != null:
return payloadChanged(_that.payload);case EntryFormEmojiChanged() when emojiChanged != null:
return emojiChanged(_that.emoji);case EntryFormColorChanged() when colorChanged != null:
return colorChanged(_that.color);case EntryFormGroupChanged() when groupChanged != null:
return groupChanged(_that.group);case EntryFormPinnedChanged() when pinnedChanged != null:
return pinnedChanged(_that.pinned);case EntryFormPasteRequested() when pasteRequested != null:
return pasteRequested();case EntryFormSubmitted() when submitted != null:
return submitted();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( EntryKind kind,  String? payload,  EntryModel? existing)  started,required TResult Function( String name)  nameChanged,required TResult Function( String payload)  payloadChanged,required TResult Function( String? emoji)  emojiChanged,required TResult Function( EntryColor color)  colorChanged,required TResult Function( EntryGroup group)  groupChanged,required TResult Function( bool pinned)  pinnedChanged,required TResult Function()  pasteRequested,required TResult Function()  submitted,}) {final _that = this;
switch (_that) {
case EntryFormStarted():
return started(_that.kind,_that.payload,_that.existing);case EntryFormNameChanged():
return nameChanged(_that.name);case EntryFormPayloadChanged():
return payloadChanged(_that.payload);case EntryFormEmojiChanged():
return emojiChanged(_that.emoji);case EntryFormColorChanged():
return colorChanged(_that.color);case EntryFormGroupChanged():
return groupChanged(_that.group);case EntryFormPinnedChanged():
return pinnedChanged(_that.pinned);case EntryFormPasteRequested():
return pasteRequested();case EntryFormSubmitted():
return submitted();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( EntryKind kind,  String? payload,  EntryModel? existing)?  started,TResult? Function( String name)?  nameChanged,TResult? Function( String payload)?  payloadChanged,TResult? Function( String? emoji)?  emojiChanged,TResult? Function( EntryColor color)?  colorChanged,TResult? Function( EntryGroup group)?  groupChanged,TResult? Function( bool pinned)?  pinnedChanged,TResult? Function()?  pasteRequested,TResult? Function()?  submitted,}) {final _that = this;
switch (_that) {
case EntryFormStarted() when started != null:
return started(_that.kind,_that.payload,_that.existing);case EntryFormNameChanged() when nameChanged != null:
return nameChanged(_that.name);case EntryFormPayloadChanged() when payloadChanged != null:
return payloadChanged(_that.payload);case EntryFormEmojiChanged() when emojiChanged != null:
return emojiChanged(_that.emoji);case EntryFormColorChanged() when colorChanged != null:
return colorChanged(_that.color);case EntryFormGroupChanged() when groupChanged != null:
return groupChanged(_that.group);case EntryFormPinnedChanged() when pinnedChanged != null:
return pinnedChanged(_that.pinned);case EntryFormPasteRequested() when pasteRequested != null:
return pasteRequested();case EntryFormSubmitted() when submitted != null:
return submitted();case _:
  return null;

}
}

}

/// @nodoc


class EntryFormStarted implements EntryFormEvent {
  const EntryFormStarted({required this.kind, this.payload, this.existing});
  

 final  EntryKind kind;
 final  String? payload;
 final  EntryModel? existing;

/// Create a copy of EntryFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryFormStartedCopyWith<EntryFormStarted> get copyWith => _$EntryFormStartedCopyWithImpl<EntryFormStarted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryFormStarted&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.payload, payload) || other.payload == payload)&&(identical(other.existing, existing) || other.existing == existing));
}


@override
int get hashCode => Object.hash(runtimeType,kind,payload,existing);

@override
String toString() {
  return 'EntryFormEvent.started(kind: $kind, payload: $payload, existing: $existing)';
}


}

/// @nodoc
abstract mixin class $EntryFormStartedCopyWith<$Res> implements $EntryFormEventCopyWith<$Res> {
  factory $EntryFormStartedCopyWith(EntryFormStarted value, $Res Function(EntryFormStarted) _then) = _$EntryFormStartedCopyWithImpl;
@useResult
$Res call({
 EntryKind kind, String? payload, EntryModel? existing
});


$EntryModelCopyWith<$Res>? get existing;

}
/// @nodoc
class _$EntryFormStartedCopyWithImpl<$Res>
    implements $EntryFormStartedCopyWith<$Res> {
  _$EntryFormStartedCopyWithImpl(this._self, this._then);

  final EntryFormStarted _self;
  final $Res Function(EntryFormStarted) _then;

/// Create a copy of EntryFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? payload = freezed,Object? existing = freezed,}) {
  return _then(EntryFormStarted(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EntryKind,payload: freezed == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as String?,existing: freezed == existing ? _self.existing : existing // ignore: cast_nullable_to_non_nullable
as EntryModel?,
  ));
}

/// Create a copy of EntryFormEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryModelCopyWith<$Res>? get existing {
    if (_self.existing == null) {
    return null;
  }

  return $EntryModelCopyWith<$Res>(_self.existing!, (value) {
    return _then(_self.copyWith(existing: value));
  });
}
}

/// @nodoc


class EntryFormNameChanged implements EntryFormEvent {
  const EntryFormNameChanged({required this.name});
  

 final  String name;

/// Create a copy of EntryFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryFormNameChangedCopyWith<EntryFormNameChanged> get copyWith => _$EntryFormNameChangedCopyWithImpl<EntryFormNameChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryFormNameChanged&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'EntryFormEvent.nameChanged(name: $name)';
}


}

/// @nodoc
abstract mixin class $EntryFormNameChangedCopyWith<$Res> implements $EntryFormEventCopyWith<$Res> {
  factory $EntryFormNameChangedCopyWith(EntryFormNameChanged value, $Res Function(EntryFormNameChanged) _then) = _$EntryFormNameChangedCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$EntryFormNameChangedCopyWithImpl<$Res>
    implements $EntryFormNameChangedCopyWith<$Res> {
  _$EntryFormNameChangedCopyWithImpl(this._self, this._then);

  final EntryFormNameChanged _self;
  final $Res Function(EntryFormNameChanged) _then;

/// Create a copy of EntryFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(EntryFormNameChanged(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class EntryFormPayloadChanged implements EntryFormEvent {
  const EntryFormPayloadChanged({required this.payload});
  

 final  String payload;

/// Create a copy of EntryFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryFormPayloadChangedCopyWith<EntryFormPayloadChanged> get copyWith => _$EntryFormPayloadChangedCopyWithImpl<EntryFormPayloadChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryFormPayloadChanged&&(identical(other.payload, payload) || other.payload == payload));
}


@override
int get hashCode => Object.hash(runtimeType,payload);

@override
String toString() {
  return 'EntryFormEvent.payloadChanged(payload: $payload)';
}


}

/// @nodoc
abstract mixin class $EntryFormPayloadChangedCopyWith<$Res> implements $EntryFormEventCopyWith<$Res> {
  factory $EntryFormPayloadChangedCopyWith(EntryFormPayloadChanged value, $Res Function(EntryFormPayloadChanged) _then) = _$EntryFormPayloadChangedCopyWithImpl;
@useResult
$Res call({
 String payload
});




}
/// @nodoc
class _$EntryFormPayloadChangedCopyWithImpl<$Res>
    implements $EntryFormPayloadChangedCopyWith<$Res> {
  _$EntryFormPayloadChangedCopyWithImpl(this._self, this._then);

  final EntryFormPayloadChanged _self;
  final $Res Function(EntryFormPayloadChanged) _then;

/// Create a copy of EntryFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? payload = null,}) {
  return _then(EntryFormPayloadChanged(
payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class EntryFormEmojiChanged implements EntryFormEvent {
  const EntryFormEmojiChanged({required this.emoji});
  

 final  String? emoji;

/// Create a copy of EntryFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryFormEmojiChangedCopyWith<EntryFormEmojiChanged> get copyWith => _$EntryFormEmojiChangedCopyWithImpl<EntryFormEmojiChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryFormEmojiChanged&&(identical(other.emoji, emoji) || other.emoji == emoji));
}


@override
int get hashCode => Object.hash(runtimeType,emoji);

@override
String toString() {
  return 'EntryFormEvent.emojiChanged(emoji: $emoji)';
}


}

/// @nodoc
abstract mixin class $EntryFormEmojiChangedCopyWith<$Res> implements $EntryFormEventCopyWith<$Res> {
  factory $EntryFormEmojiChangedCopyWith(EntryFormEmojiChanged value, $Res Function(EntryFormEmojiChanged) _then) = _$EntryFormEmojiChangedCopyWithImpl;
@useResult
$Res call({
 String? emoji
});




}
/// @nodoc
class _$EntryFormEmojiChangedCopyWithImpl<$Res>
    implements $EntryFormEmojiChangedCopyWith<$Res> {
  _$EntryFormEmojiChangedCopyWithImpl(this._self, this._then);

  final EntryFormEmojiChanged _self;
  final $Res Function(EntryFormEmojiChanged) _then;

/// Create a copy of EntryFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? emoji = freezed,}) {
  return _then(EntryFormEmojiChanged(
emoji: freezed == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class EntryFormColorChanged implements EntryFormEvent {
  const EntryFormColorChanged({required this.color});
  

 final  EntryColor color;

/// Create a copy of EntryFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryFormColorChangedCopyWith<EntryFormColorChanged> get copyWith => _$EntryFormColorChangedCopyWithImpl<EntryFormColorChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryFormColorChanged&&(identical(other.color, color) || other.color == color));
}


@override
int get hashCode => Object.hash(runtimeType,color);

@override
String toString() {
  return 'EntryFormEvent.colorChanged(color: $color)';
}


}

/// @nodoc
abstract mixin class $EntryFormColorChangedCopyWith<$Res> implements $EntryFormEventCopyWith<$Res> {
  factory $EntryFormColorChangedCopyWith(EntryFormColorChanged value, $Res Function(EntryFormColorChanged) _then) = _$EntryFormColorChangedCopyWithImpl;
@useResult
$Res call({
 EntryColor color
});




}
/// @nodoc
class _$EntryFormColorChangedCopyWithImpl<$Res>
    implements $EntryFormColorChangedCopyWith<$Res> {
  _$EntryFormColorChangedCopyWithImpl(this._self, this._then);

  final EntryFormColorChanged _self;
  final $Res Function(EntryFormColorChanged) _then;

/// Create a copy of EntryFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? color = null,}) {
  return _then(EntryFormColorChanged(
color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as EntryColor,
  ));
}


}

/// @nodoc


class EntryFormGroupChanged implements EntryFormEvent {
  const EntryFormGroupChanged({required this.group});
  

 final  EntryGroup group;

/// Create a copy of EntryFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryFormGroupChangedCopyWith<EntryFormGroupChanged> get copyWith => _$EntryFormGroupChangedCopyWithImpl<EntryFormGroupChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryFormGroupChanged&&(identical(other.group, group) || other.group == group));
}


@override
int get hashCode => Object.hash(runtimeType,group);

@override
String toString() {
  return 'EntryFormEvent.groupChanged(group: $group)';
}


}

/// @nodoc
abstract mixin class $EntryFormGroupChangedCopyWith<$Res> implements $EntryFormEventCopyWith<$Res> {
  factory $EntryFormGroupChangedCopyWith(EntryFormGroupChanged value, $Res Function(EntryFormGroupChanged) _then) = _$EntryFormGroupChangedCopyWithImpl;
@useResult
$Res call({
 EntryGroup group
});




}
/// @nodoc
class _$EntryFormGroupChangedCopyWithImpl<$Res>
    implements $EntryFormGroupChangedCopyWith<$Res> {
  _$EntryFormGroupChangedCopyWithImpl(this._self, this._then);

  final EntryFormGroupChanged _self;
  final $Res Function(EntryFormGroupChanged) _then;

/// Create a copy of EntryFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? group = null,}) {
  return _then(EntryFormGroupChanged(
group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as EntryGroup,
  ));
}


}

/// @nodoc


class EntryFormPinnedChanged implements EntryFormEvent {
  const EntryFormPinnedChanged({required this.pinned});
  

 final  bool pinned;

/// Create a copy of EntryFormEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryFormPinnedChangedCopyWith<EntryFormPinnedChanged> get copyWith => _$EntryFormPinnedChangedCopyWithImpl<EntryFormPinnedChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryFormPinnedChanged&&(identical(other.pinned, pinned) || other.pinned == pinned));
}


@override
int get hashCode => Object.hash(runtimeType,pinned);

@override
String toString() {
  return 'EntryFormEvent.pinnedChanged(pinned: $pinned)';
}


}

/// @nodoc
abstract mixin class $EntryFormPinnedChangedCopyWith<$Res> implements $EntryFormEventCopyWith<$Res> {
  factory $EntryFormPinnedChangedCopyWith(EntryFormPinnedChanged value, $Res Function(EntryFormPinnedChanged) _then) = _$EntryFormPinnedChangedCopyWithImpl;
@useResult
$Res call({
 bool pinned
});




}
/// @nodoc
class _$EntryFormPinnedChangedCopyWithImpl<$Res>
    implements $EntryFormPinnedChangedCopyWith<$Res> {
  _$EntryFormPinnedChangedCopyWithImpl(this._self, this._then);

  final EntryFormPinnedChanged _self;
  final $Res Function(EntryFormPinnedChanged) _then;

/// Create a copy of EntryFormEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pinned = null,}) {
  return _then(EntryFormPinnedChanged(
pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class EntryFormPasteRequested implements EntryFormEvent {
  const EntryFormPasteRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryFormPasteRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EntryFormEvent.pasteRequested()';
}


}




/// @nodoc


class EntryFormSubmitted implements EntryFormEvent {
  const EntryFormSubmitted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryFormSubmitted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EntryFormEvent.submitted()';
}


}




// dart format on
