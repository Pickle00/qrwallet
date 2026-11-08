import 'package:drift/drift.dart';
import 'package:qrwallet/core/database/app_database.dart';
import 'package:qrwallet/models/entry_draft_model.dart';
import 'package:qrwallet/models/entry_model.dart';

extension EntryRowMapper on EntryRow {
  EntryModel toModel() => EntryModel(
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
  EntryRowsCompanion toInsertCompanion() => EntryRowsCompanion(
    name: Value(name.trim()),
    emoji: Value(emoji),
    color: Value(color),
    payload: Value(payload.trim()),
    kind: Value(kind),
    entryGroup: Value(group),
    pinned: Value(pinned),
    protected: Value(protected),
    sortOrder: const Value(0),
    createdAt: Value(DateTime.now()),
  );

  /// For an existing row: leaves `sortOrder` and `createdAt` untouched.
  EntryRowsCompanion toUpdateCompanion() => EntryRowsCompanion(
    name: Value(name.trim()),
    emoji: Value(emoji),
    color: Value(color),
    payload: Value(payload.trim()),
    kind: Value(kind),
    entryGroup: Value(group),
    pinned: Value(pinned),
    protected: Value(protected),
  );
}
