// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeEvent()';
}


}

/// @nodoc
class $HomeEventCopyWith<$Res>  {
$HomeEventCopyWith(HomeEvent _, $Res Function(HomeEvent) __);
}


/// Adds pattern-matching-related methods to [HomeEvent].
extension HomeEventPatterns on HomeEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HomeStarted value)?  started,TResult Function( HomeGroupSelected value)?  groupSelected,TResult Function( HomeSearchToggled value)?  searchToggled,TResult Function( HomeQueryChanged value)?  queryChanged,TResult Function( HomeEntryPinToggled value)?  entryPinToggled,TResult Function( HomeEntryDeleted value)?  entryDeleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HomeStarted() when started != null:
return started(_that);case HomeGroupSelected() when groupSelected != null:
return groupSelected(_that);case HomeSearchToggled() when searchToggled != null:
return searchToggled(_that);case HomeQueryChanged() when queryChanged != null:
return queryChanged(_that);case HomeEntryPinToggled() when entryPinToggled != null:
return entryPinToggled(_that);case HomeEntryDeleted() when entryDeleted != null:
return entryDeleted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HomeStarted value)  started,required TResult Function( HomeGroupSelected value)  groupSelected,required TResult Function( HomeSearchToggled value)  searchToggled,required TResult Function( HomeQueryChanged value)  queryChanged,required TResult Function( HomeEntryPinToggled value)  entryPinToggled,required TResult Function( HomeEntryDeleted value)  entryDeleted,}){
final _that = this;
switch (_that) {
case HomeStarted():
return started(_that);case HomeGroupSelected():
return groupSelected(_that);case HomeSearchToggled():
return searchToggled(_that);case HomeQueryChanged():
return queryChanged(_that);case HomeEntryPinToggled():
return entryPinToggled(_that);case HomeEntryDeleted():
return entryDeleted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HomeStarted value)?  started,TResult? Function( HomeGroupSelected value)?  groupSelected,TResult? Function( HomeSearchToggled value)?  searchToggled,TResult? Function( HomeQueryChanged value)?  queryChanged,TResult? Function( HomeEntryPinToggled value)?  entryPinToggled,TResult? Function( HomeEntryDeleted value)?  entryDeleted,}){
final _that = this;
switch (_that) {
case HomeStarted() when started != null:
return started(_that);case HomeGroupSelected() when groupSelected != null:
return groupSelected(_that);case HomeSearchToggled() when searchToggled != null:
return searchToggled(_that);case HomeQueryChanged() when queryChanged != null:
return queryChanged(_that);case HomeEntryPinToggled() when entryPinToggled != null:
return entryPinToggled(_that);case HomeEntryDeleted() when entryDeleted != null:
return entryDeleted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( EntryGroup? group)?  groupSelected,TResult Function()?  searchToggled,TResult Function( String query)?  queryChanged,TResult Function( EntryModel entry)?  entryPinToggled,TResult Function( int id)?  entryDeleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HomeStarted() when started != null:
return started();case HomeGroupSelected() when groupSelected != null:
return groupSelected(_that.group);case HomeSearchToggled() when searchToggled != null:
return searchToggled();case HomeQueryChanged() when queryChanged != null:
return queryChanged(_that.query);case HomeEntryPinToggled() when entryPinToggled != null:
return entryPinToggled(_that.entry);case HomeEntryDeleted() when entryDeleted != null:
return entryDeleted(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( EntryGroup? group)  groupSelected,required TResult Function()  searchToggled,required TResult Function( String query)  queryChanged,required TResult Function( EntryModel entry)  entryPinToggled,required TResult Function( int id)  entryDeleted,}) {final _that = this;
switch (_that) {
case HomeStarted():
return started();case HomeGroupSelected():
return groupSelected(_that.group);case HomeSearchToggled():
return searchToggled();case HomeQueryChanged():
return queryChanged(_that.query);case HomeEntryPinToggled():
return entryPinToggled(_that.entry);case HomeEntryDeleted():
return entryDeleted(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( EntryGroup? group)?  groupSelected,TResult? Function()?  searchToggled,TResult? Function( String query)?  queryChanged,TResult? Function( EntryModel entry)?  entryPinToggled,TResult? Function( int id)?  entryDeleted,}) {final _that = this;
switch (_that) {
case HomeStarted() when started != null:
return started();case HomeGroupSelected() when groupSelected != null:
return groupSelected(_that.group);case HomeSearchToggled() when searchToggled != null:
return searchToggled();case HomeQueryChanged() when queryChanged != null:
return queryChanged(_that.query);case HomeEntryPinToggled() when entryPinToggled != null:
return entryPinToggled(_that.entry);case HomeEntryDeleted() when entryDeleted != null:
return entryDeleted(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class HomeStarted implements HomeEvent {
  const HomeStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeEvent.started()';
}


}




/// @nodoc


class HomeGroupSelected implements HomeEvent {
  const HomeGroupSelected({required this.group});
  

 final  EntryGroup? group;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeGroupSelectedCopyWith<HomeGroupSelected> get copyWith => _$HomeGroupSelectedCopyWithImpl<HomeGroupSelected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeGroupSelected&&(identical(other.group, group) || other.group == group));
}


@override
int get hashCode => Object.hash(runtimeType,group);

@override
String toString() {
  return 'HomeEvent.groupSelected(group: $group)';
}


}

/// @nodoc
abstract mixin class $HomeGroupSelectedCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $HomeGroupSelectedCopyWith(HomeGroupSelected value, $Res Function(HomeGroupSelected) _then) = _$HomeGroupSelectedCopyWithImpl;
@useResult
$Res call({
 EntryGroup? group
});




}
/// @nodoc
class _$HomeGroupSelectedCopyWithImpl<$Res>
    implements $HomeGroupSelectedCopyWith<$Res> {
  _$HomeGroupSelectedCopyWithImpl(this._self, this._then);

  final HomeGroupSelected _self;
  final $Res Function(HomeGroupSelected) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? group = freezed,}) {
  return _then(HomeGroupSelected(
group: freezed == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as EntryGroup?,
  ));
}


}

/// @nodoc


class HomeSearchToggled implements HomeEvent {
  const HomeSearchToggled();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeSearchToggled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'HomeEvent.searchToggled()';
}


}




/// @nodoc


class HomeQueryChanged implements HomeEvent {
  const HomeQueryChanged({required this.query});
  

 final  String query;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeQueryChangedCopyWith<HomeQueryChanged> get copyWith => _$HomeQueryChangedCopyWithImpl<HomeQueryChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeQueryChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'HomeEvent.queryChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class $HomeQueryChangedCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $HomeQueryChangedCopyWith(HomeQueryChanged value, $Res Function(HomeQueryChanged) _then) = _$HomeQueryChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$HomeQueryChangedCopyWithImpl<$Res>
    implements $HomeQueryChangedCopyWith<$Res> {
  _$HomeQueryChangedCopyWithImpl(this._self, this._then);

  final HomeQueryChanged _self;
  final $Res Function(HomeQueryChanged) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(HomeQueryChanged(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class HomeEntryPinToggled implements HomeEvent {
  const HomeEntryPinToggled({required this.entry});
  

 final  EntryModel entry;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeEntryPinToggledCopyWith<HomeEntryPinToggled> get copyWith => _$HomeEntryPinToggledCopyWithImpl<HomeEntryPinToggled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeEntryPinToggled&&(identical(other.entry, entry) || other.entry == entry));
}


@override
int get hashCode => Object.hash(runtimeType,entry);

@override
String toString() {
  return 'HomeEvent.entryPinToggled(entry: $entry)';
}


}

/// @nodoc
abstract mixin class $HomeEntryPinToggledCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $HomeEntryPinToggledCopyWith(HomeEntryPinToggled value, $Res Function(HomeEntryPinToggled) _then) = _$HomeEntryPinToggledCopyWithImpl;
@useResult
$Res call({
 EntryModel entry
});


$EntryModelCopyWith<$Res> get entry;

}
/// @nodoc
class _$HomeEntryPinToggledCopyWithImpl<$Res>
    implements $HomeEntryPinToggledCopyWith<$Res> {
  _$HomeEntryPinToggledCopyWithImpl(this._self, this._then);

  final HomeEntryPinToggled _self;
  final $Res Function(HomeEntryPinToggled) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entry = null,}) {
  return _then(HomeEntryPinToggled(
entry: null == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as EntryModel,
  ));
}

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryModelCopyWith<$Res> get entry {
  
  return $EntryModelCopyWith<$Res>(_self.entry, (value) {
    return _then(_self.copyWith(entry: value));
  });
}
}

/// @nodoc


class HomeEntryDeleted implements HomeEvent {
  const HomeEntryDeleted({required this.id});
  

 final  int id;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeEntryDeletedCopyWith<HomeEntryDeleted> get copyWith => _$HomeEntryDeletedCopyWithImpl<HomeEntryDeleted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeEntryDeleted&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'HomeEvent.entryDeleted(id: $id)';
}


}

/// @nodoc
abstract mixin class $HomeEntryDeletedCopyWith<$Res> implements $HomeEventCopyWith<$Res> {
  factory $HomeEntryDeletedCopyWith(HomeEntryDeleted value, $Res Function(HomeEntryDeleted) _then) = _$HomeEntryDeletedCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$HomeEntryDeletedCopyWithImpl<$Res>
    implements $HomeEntryDeletedCopyWith<$Res> {
  _$HomeEntryDeletedCopyWithImpl(this._self, this._then);

  final HomeEntryDeleted _self;
  final $Res Function(HomeEntryDeleted) _then;

/// Create a copy of HomeEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(HomeEntryDeleted(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
