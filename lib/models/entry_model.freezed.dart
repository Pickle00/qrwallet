// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'entry_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EntryModel {

 int get id; String get name;// Null means the tile shows the name's initials instead of an emoji.
 String? get emoji; EntryColor get color; String get payload; EntryKind get kind; EntryGroup get group; bool get pinned;// Needs a biometric check before the entry is shown.
 bool get protected; int get sortOrder; DateTime get createdAt;
/// Create a copy of EntryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryModelCopyWith<EntryModel> get copyWith => _$EntryModelCopyWithImpl<EntryModel>(this as EntryModel, _$identity);

  /// Serializes this EntryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.color, color) || other.color == color)&&(identical(other.payload, payload) || other.payload == payload)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.group, group) || other.group == group)&&(identical(other.pinned, pinned) || other.pinned == pinned)&&(identical(other.protected, protected) || other.protected == protected)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,emoji,color,payload,kind,group,pinned,protected,sortOrder,createdAt);

@override
String toString() {
  return 'EntryModel(id: $id, name: $name, emoji: $emoji, color: $color, payload: $payload, kind: $kind, group: $group, pinned: $pinned, protected: $protected, sortOrder: $sortOrder, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $EntryModelCopyWith<$Res>  {
  factory $EntryModelCopyWith(EntryModel value, $Res Function(EntryModel) _then) = _$EntryModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? emoji, EntryColor color, String payload, EntryKind kind, EntryGroup group, bool pinned, bool protected, int sortOrder, DateTime createdAt
});




}
/// @nodoc
class _$EntryModelCopyWithImpl<$Res>
    implements $EntryModelCopyWith<$Res> {
  _$EntryModelCopyWithImpl(this._self, this._then);

  final EntryModel _self;
  final $Res Function(EntryModel) _then;

/// Create a copy of EntryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? emoji = freezed,Object? color = null,Object? payload = null,Object? kind = null,Object? group = null,Object? pinned = null,Object? protected = null,Object? sortOrder = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,emoji: freezed == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String?,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as EntryColor,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EntryKind,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as EntryGroup,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,protected: null == protected ? _self.protected : protected // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [EntryModel].
extension EntryModelPatterns on EntryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EntryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EntryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EntryModel value)  $default,){
final _that = this;
switch (_that) {
case _EntryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EntryModel value)?  $default,){
final _that = this;
switch (_that) {
case _EntryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? emoji,  EntryColor color,  String payload,  EntryKind kind,  EntryGroup group,  bool pinned,  bool protected,  int sortOrder,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EntryModel() when $default != null:
return $default(_that.id,_that.name,_that.emoji,_that.color,_that.payload,_that.kind,_that.group,_that.pinned,_that.protected,_that.sortOrder,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? emoji,  EntryColor color,  String payload,  EntryKind kind,  EntryGroup group,  bool pinned,  bool protected,  int sortOrder,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _EntryModel():
return $default(_that.id,_that.name,_that.emoji,_that.color,_that.payload,_that.kind,_that.group,_that.pinned,_that.protected,_that.sortOrder,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? emoji,  EntryColor color,  String payload,  EntryKind kind,  EntryGroup group,  bool pinned,  bool protected,  int sortOrder,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _EntryModel() when $default != null:
return $default(_that.id,_that.name,_that.emoji,_that.color,_that.payload,_that.kind,_that.group,_that.pinned,_that.protected,_that.sortOrder,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EntryModel implements EntryModel {
  const _EntryModel({required this.id, required this.name, this.emoji, required this.color, required this.payload, required this.kind, required this.group, required this.pinned, this.protected = false, required this.sortOrder, required this.createdAt});
  factory _EntryModel.fromJson(Map<String, dynamic> json) => _$EntryModelFromJson(json);

@override final  int id;
@override final  String name;
// Null means the tile shows the name's initials instead of an emoji.
@override final  String? emoji;
@override final  EntryColor color;
@override final  String payload;
@override final  EntryKind kind;
@override final  EntryGroup group;
@override final  bool pinned;
// Needs a biometric check before the entry is shown.
@override@JsonKey() final  bool protected;
@override final  int sortOrder;
@override final  DateTime createdAt;

/// Create a copy of EntryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EntryModelCopyWith<_EntryModel> get copyWith => __$EntryModelCopyWithImpl<_EntryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EntryModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EntryModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.emoji, emoji) || other.emoji == emoji)&&(identical(other.color, color) || other.color == color)&&(identical(other.payload, payload) || other.payload == payload)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.group, group) || other.group == group)&&(identical(other.pinned, pinned) || other.pinned == pinned)&&(identical(other.protected, protected) || other.protected == protected)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,emoji,color,payload,kind,group,pinned,protected,sortOrder,createdAt);

@override
String toString() {
  return 'EntryModel(id: $id, name: $name, emoji: $emoji, color: $color, payload: $payload, kind: $kind, group: $group, pinned: $pinned, protected: $protected, sortOrder: $sortOrder, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$EntryModelCopyWith<$Res> implements $EntryModelCopyWith<$Res> {
  factory _$EntryModelCopyWith(_EntryModel value, $Res Function(_EntryModel) _then) = __$EntryModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? emoji, EntryColor color, String payload, EntryKind kind, EntryGroup group, bool pinned, bool protected, int sortOrder, DateTime createdAt
});




}
/// @nodoc
class __$EntryModelCopyWithImpl<$Res>
    implements _$EntryModelCopyWith<$Res> {
  __$EntryModelCopyWithImpl(this._self, this._then);

  final _EntryModel _self;
  final $Res Function(_EntryModel) _then;

/// Create a copy of EntryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? emoji = freezed,Object? color = null,Object? payload = null,Object? kind = null,Object? group = null,Object? pinned = null,Object? protected = null,Object? sortOrder = null,Object? createdAt = null,}) {
  return _then(_EntryModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,emoji: freezed == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String?,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as EntryColor,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EntryKind,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as EntryGroup,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,protected: null == protected ? _self.protected : protected // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
