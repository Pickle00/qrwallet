import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:qrwallet/models/entry_color.dart';
import 'package:qrwallet/models/entry_group.dart';
import 'package:qrwallet/models/entry_kind.dart';

part 'entry_model.freezed.dart';
part 'entry_model.g.dart';

@freezed
abstract class EntryModel with _$EntryModel {
  const factory EntryModel({
    required int id,
    required String name,
    // Null means the tile shows the name's initials instead of an emoji.
    String? emoji,
    required EntryColor color,
    required String payload,
    required EntryKind kind,
    required EntryGroup group,
    required bool pinned,
    // Needs a biometric check before the entry is shown.
    @Default(false) bool protected,
    required int sortOrder,
    required DateTime createdAt,
  }) = _EntryModel;

  factory EntryModel.fromJson(Map<String, dynamic> json) =>
      _$EntryModelFromJson(json);
}
