// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entry_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EntryModel _$EntryModelFromJson(Map<String, dynamic> json) => _EntryModel(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  emoji: json['emoji'] as String?,
  color: $enumDecode(_$EntryColorEnumMap, json['color']),
  payload: json['payload'] as String,
  kind: $enumDecode(_$EntryKindEnumMap, json['kind']),
  group: $enumDecode(_$EntryGroupEnumMap, json['group']),
  pinned: json['pinned'] as bool,
  protected: json['protected'] as bool? ?? false,
  sortOrder: (json['sortOrder'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$EntryModelToJson(_EntryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'emoji': instance.emoji,
      'color': _$EntryColorEnumMap[instance.color]!,
      'payload': instance.payload,
      'kind': _$EntryKindEnumMap[instance.kind]!,
      'group': _$EntryGroupEnumMap[instance.group]!,
      'pinned': instance.pinned,
      'protected': instance.protected,
      'sortOrder': instance.sortOrder,
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$EntryColorEnumMap = {
  EntryColor.slate: 'slate',
  EntryColor.red: 'red',
  EntryColor.orange: 'orange',
  EntryColor.green: 'green',
  EntryColor.teal: 'teal',
  EntryColor.blue: 'blue',
  EntryColor.purple: 'purple',
  EntryColor.pink: 'pink',
};

const _$EntryKindEnumMap = {
  EntryKind.qr: 'qr',
  EntryKind.link: 'link',
  EntryKind.text: 'text',
};

const _$EntryGroupEnumMap = {
  EntryGroup.pay: 'pay',
  EntryGroup.social: 'social',
  EntryGroup.other: 'other',
};
