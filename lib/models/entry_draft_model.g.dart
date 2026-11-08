// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entry_draft_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EntryDraftModel _$EntryDraftModelFromJson(Map<String, dynamic> json) =>
    _EntryDraftModel(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String,
      emoji: json['emoji'] as String?,
      color: $enumDecode(_$EntryColorEnumMap, json['color']),
      payload: json['payload'] as String,
      kind: $enumDecode(_$EntryKindEnumMap, json['kind']),
      group: $enumDecode(_$EntryGroupEnumMap, json['group']),
      pinned: json['pinned'] as bool,
      protected: json['protected'] as bool? ?? false,
    );

Map<String, dynamic> _$EntryDraftModelToJson(_EntryDraftModel instance) =>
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
