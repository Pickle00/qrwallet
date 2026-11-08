// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'entry_draft_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EntryDraftModel {

 int? get id; String get name; String? get emoji; EntryColor get color; String get payload; EntryKind get kind; EntryGroup get group; bool get pinned; bool get protected;
/// Create a copy of EntryDraftModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryDraftModelCopyWith<EntryDraftModel> get copyWith => _$EntryDraftModelCopyWithImpl<EntryDraftModel>(this as EntryDraftModel, _$identity);

  /// Serializes this EntryDraftModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryDraftModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.color, color) || other.color == color)&&(identical(other.payload, payload) || other.payload == payload)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.group, group) || other.group == group)&&(identical(other.pinned, pinned) || other.pinned == pinned)&&(identical(other.protected, protected) || other.protected == protected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,emoji,color,payload,kind,group,pinned,protected);

@override
String toString() {
  return 'EntryDraftModel(id: $id, name: $name, emoji: $emoji, color: $color, payload: $payload, kind: $kind, group: $group, pinned: $pinned, protected: $protected)';
}


}

/// @nodoc
abstract mixin class $EntryDraftModelCopyWith<$Res>  {
  factory $EntryDraftModelCopyWith(EntryDraftModel value, $Res Function(EntryDraftModel) _then) = _$EntryDraftModelCopyWithImpl;
@useResult
$Res call({
 int? id, String name, String? emoji, EntryColor color, String payload, EntryKind kind, EntryGroup group, bool pinned, bool protected
});




}
/// @nodoc
class _$EntryDraftModelCopyWithImpl<$Res>
    implements $EntryDraftModelCopyWith<$Res> {
  _$EntryDraftModelCopyWithImpl(this._self, this._then);

  final EntryDraftModel _self;
  final $Res Function(EntryDraftModel) _then;

/// Create a copy of EntryDraftModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? emoji = freezed,Object? color = null,Object? payload = null,Object? kind = null,Object? group = null,Object? pinned = null,Object? protected = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,emoji: freezed == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String?,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as EntryColor,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EntryKind,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as EntryGroup,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,protected: null == protected ? _self.protected : protected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EntryDraftModel].
extension EntryDraftModelPatterns on EntryDraftModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EntryDraftModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EntryDraftModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EntryDraftModel value)  $default,){
final _that = this;
switch (_that) {
case _EntryDraftModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EntryDraftModel value)?  $default,){
final _that = this;
switch (_that) {
case _EntryDraftModel() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String name,  String? emoji,  EntryColor color,  String payload,  EntryKind kind,  EntryGroup group,  bool pinned,  bool protected)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EntryDraftModel() when $default != null:
return $default(_that.id,_that.name,_that.emoji,_that.color,_that.payload,_that.kind,_that.group,_that.pinned,_that.protected);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String name,  String? emoji,  EntryColor color,  String payload,  EntryKind kind,  EntryGroup group,  bool pinned,  bool protected)  $default,) {final _that = this;
switch (_that) {
case _EntryDraftModel():
return $default(_that.id,_that.name,_that.emoji,_that.color,_that.payload,_that.kind,_that.group,_that.pinned,_that.protected);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String name,  String? emoji,  EntryColor color,  String payload,  EntryKind kind,  EntryGroup group,  bool pinned,  bool protected)?  $default,) {final _that = this;
switch (_that) {
case _EntryDraftModel() when $default != null:
return $default(_that.id,_that.name,_that.emoji,_that.color,_that.payload,_that.kind,_that.group,_that.pinned,_that.protected);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EntryDraftModel implements EntryDraftModel {
  const _EntryDraftModel({this.id, required this.name, this.emoji, required this.color, required this.payload, required this.kind, required this.group, required this.pinned, this.protected = false});
  factory _EntryDraftModel.fromJson(Map<String, dynamic> json) => _$EntryDraftModelFromJson(json);

@override final  int? id;
@override final  String name;
@override final  String? emoji;
@override final  EntryColor color;
@override final  String payload;
@override final  EntryKind kind;
@override final  EntryGroup group;
@override final  bool pinned;
@override@JsonKey() final  bool protected;

/// Create a copy of EntryDraftModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EntryDraftModelCopyWith<_EntryDraftModel> get copyWith => __$EntryDraftModelCopyWithImpl<_EntryDraftModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EntryDraftModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EntryDraftModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.color, color) || other.color == color)&&(identical(other.payload, payload) || other.payload == payload)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.group, group) || other.group == group)&&(identical(other.pinned, pinned) || other.pinned == pinned)&&(identical(other.protected, protected) || other.protected == protected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,emoji,color,payload,kind,group,pinned,protected);

@override
String toString() {
  return 'EntryDraftModel(id: $id, name: $name, emoji: $emoji, color: $color, payload: $payload, kind: $kind, group: $group, pinned: $pinned, protected: $protected)';
}


}

/// @nodoc
abstract mixin class _$EntryDraftModelCopyWith<$Res> implements $EntryDraftModelCopyWith<$Res> {
  factory _$EntryDraftModelCopyWith(_EntryDraftModel value, $Res Function(_EntryDraftModel) _then) = __$EntryDraftModelCopyWithImpl;
@override @useResult
$Res call({
 int? id, String name, String? emoji, EntryColor color, String payload, EntryKind kind, EntryGroup group, bool pinned, bool protected
});




}
/// @nodoc
class __$EntryDraftModelCopyWithImpl<$Res>
    implements _$EntryDraftModelCopyWith<$Res> {
  __$EntryDraftModelCopyWithImpl(this._self, this._then);

  final _EntryDraftModel _self;
  final $Res Function(_EntryDraftModel) _then;

/// Create a copy of EntryDraftModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? emoji = freezed,Object? color = null,Object? payload = null,Object? kind = null,Object? group = null,Object? pinned = null,Object? protected = null,}) {
  return _then(_EntryDraftModel(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,emoji: freezed == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String?,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as EntryColor,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EntryKind,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as EntryGroup,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,protected: null == protected ? _self.protected : protected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
