import 'package:drift/drift.dart';
import 'package:qrwallet/core/database/app_database.dart';
import 'package:qrwallet/models/entry_draft_model.dart';
import 'package:qrwallet/models/entry_model.dart';

extension EntryRowMapper on EntryRow {
  /// [payload] is the decrypted content; the row holds it encrypted.
  EntryModel toModel({required String payload}) => EntryModel(
    id: id,
    name: name,
    emoji: emoji,
    color: color,
    payload: payload,
    kind: kind,
    group: entryGroup,
    pinned: pinned,
    protected: protected,
    sortOrder: sortOrder,
    createdAt: createdAt,
  );
}

extension EntryDraftMapper on EntryDraftModel {
  /// For a new row. The DAO assigns `sortOrder` when it inserts.
  /// [encryptedPayload] is the content as it is stored.
  EntryRowsCompanion toInsertCompanion({required String encryptedPayload}) =>
      EntryRowsCompanion(
        name: Value(name.trim()),
        emoji: Value(emoji),
        color: Value(color),
        payload: Value(encryptedPayload),
        kind: Value(kind),
        entryGroup: Value(group),
        pinned: Value(pinned),
        protected: Value(protected),
        sortOrder: const Value(0),
        createdAt: Value(DateTime.now()),
      );

  /// For an existing row: leaves `sortOrder` and `createdAt` untouched.
  EntryRowsCompanion toUpdateCompanion({required String encryptedPayload}) =>
      EntryRowsCompanion(
        name: Value(name.trim()),
        emoji: Value(emoji),
        color: Value(color),
        payload: Value(encryptedPayload),
        kind: Value(kind),
        entryGroup: Value(group),
        pinned: Value(pinned),
        protected: Value(protected),
      );
}
