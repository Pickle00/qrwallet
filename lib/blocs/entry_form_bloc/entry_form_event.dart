import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:qrwallet/models/entry_color.dart';
import 'package:qrwallet/models/entry_group.dart';
import 'package:qrwallet/models/entry_kind.dart';
import 'package:qrwallet/models/entry_model.dart';

part 'entry_form_event.freezed.dart';

@freezed
sealed class EntryFormEvent with _$EntryFormEvent {
  /// Opens the form for a new entry of [kind], or for [existing] when editing.
  /// [payload] is the scanned text for a new QR entry.
  const factory EntryFormEvent.started({
    required EntryKind kind,
    String? payload,
    EntryModel? existing,
  }) = EntryFormStarted;
  const factory EntryFormEvent.nameChanged({required String name}) =
      EntryFormNameChanged;
  const factory EntryFormEvent.payloadChanged({required String payload}) =
      EntryFormPayloadChanged;
  const factory EntryFormEvent.emojiChanged({required String? emoji}) =
      EntryFormEmojiChanged;
  const factory EntryFormEvent.colorChanged({required EntryColor color}) =
      EntryFormColorChanged;
  const factory EntryFormEvent.groupChanged({required EntryGroup group}) =
      EntryFormGroupChanged;
  const factory EntryFormEvent.pinnedChanged({required bool pinned}) =
      EntryFormPinnedChanged;
  const factory EntryFormEvent.pasteRequested() = EntryFormPasteRequested;
  const factory EntryFormEvent.submitted() = EntryFormSubmitted;
}
