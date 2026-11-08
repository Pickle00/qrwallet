import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:qrwallet/models/entry_color.dart';
import 'package:qrwallet/models/entry_group.dart';
import 'package:qrwallet/models/entry_kind.dart';

part 'entry_draft_model.freezed.dart';
part 'entry_draft_model.g.dart';

/// Editable shape of an entry before it is saved (add) or while it is being
/// changed (edit). `id` is null for a brand-new entry.
@freezed
abstract class EntryDraftModel with _$EntryDraftModel {
  const factory EntryDraftModel({
    int? id,
    required String name,
    String? emoji,
    required EntryColor color,
    required String payload,
    required EntryKind kind,
    required EntryGroup group,
    required bool pinned,
    @Default(false) bool protected,
  }) = _EntryDraftModel;

  factory EntryDraftModel.fromJson(Map<String, dynamic> json) =>
      _$EntryDraftModelFromJson(json);
}
