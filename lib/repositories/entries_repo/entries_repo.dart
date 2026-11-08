import 'dart:async';

import 'package:qrwallet/core/database/daos/entries_dao.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';
import 'package:qrwallet/models/entry_draft_model.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/repositories/entries_repo/entries_backup_codec.dart';
import 'package:qrwallet/repositories/entries_repo/entries_mappers.dart';

class EntriesRepo {
  EntriesRepo({required EntriesDao dao}) : _dao = dao;

  final EntriesDao _dao;

  Stream<List<EntryModel>> watchEntries() {
    return _dao
        .watchAll()
        .map((rows) => rows.map((row) => row.toModel()).toList())
        .transform(_storageErrors());
  }

  /// Emits null once the entry has been deleted.
  Stream<EntryModel?> watchEntry(int id) {
    return _dao
        .watchById(id)
        .map((row) => row?.toModel())
        .transform(_storageErrors());
  }

  Future<int> addEntry(EntryDraftModel draft) {
    return _guard(() => _dao.insertAtEnd(draft.toInsertCompanion()));
  }

  Future<void> updateEntry(EntryDraftModel draft) async {
    final id = draft.id;
    if (id == null) throw const NotFoundException('entry without id');
    final changed = await _guard(
      () => _dao.updateById(id, draft.toUpdateCompanion()),
    );
    if (changed == 0) throw NotFoundException('entry $id');
  }

  Future<void> setPinned(int id, {required bool pinned}) async {
    final changed = await _guard(() => _dao.setPinned(id, pinned: pinned));
    if (changed == 0) throw NotFoundException('entry $id');
  }

  Future<void> setProtected(int id, {required bool protected}) async {
    final changed = await _guard(
      () => _dao.setProtected(id, protected: protected),
    );
    if (changed == 0) throw NotFoundException('entry $id');
  }

  Future<void> deleteEntry(int id) async {
    await _guard(() => _dao.deleteById(id));
  }

  Future<void> deleteAll() async {
    await _guard(_dao.deleteAll);
  }

  /// Every entry as backup file text.
  Future<String> exportBackup() async {
    final rows = await _guard(_dao.getAll);
    return EntriesBackupCodec.encode(rows.map((row) => row.toModel()).toList());
  }

  /// Adds the entries of a backup that are not saved yet (same name and
  /// content) and returns how many were added.
  /// Throws [BackupFormatException] when [text] is not a backup.
  Future<int> restoreBackup(String text) async {
    final drafts = EntriesBackupCodec.decode(text);
    final existing = await _guard(_dao.getAll);
    final known = {
      for (final row in existing) _identity(row.name, row.payload),
    };
    final fresh = <EntryDraftModel>[];
    for (final draft in drafts) {
      if (known.add(_identity(draft.name, draft.payload))) fresh.add(draft);
    }
    await _guard(
      () => _dao.insertAllAtEnd(
        fresh.map((draft) => draft.toInsertCompanion()).toList(),
      ),
    );
    return fresh.length;
  }

  (String, String) _identity(String name, String payload) =>
      (name.trim(), payload.trim());

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on Object catch (e) {
      throw StorageException(e.toString());
    }
  }

  StreamTransformer<T, T> _storageErrors<T>() {
    return StreamTransformer<T, T>.fromHandlers(
      handleError: (error, stackTrace, sink) {
        sink.addError(StorageException(error.toString()), stackTrace);
      },
    );
  }
}
