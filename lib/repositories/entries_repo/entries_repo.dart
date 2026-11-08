import 'dart:async';

import 'package:qrwallet/core/database/app_database.dart';
import 'package:qrwallet/core/database/daos/entries_dao.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';
import 'package:qrwallet/core/services/payload_cipher.dart';
import 'package:qrwallet/models/entry_draft_model.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/repositories/entries_repo/entries_backup_codec.dart';
import 'package:qrwallet/repositories/entries_repo/entries_mappers.dart';

/// Saved entries. The content of each entry (its `payload`) is encrypted in the
/// database and decrypted here, so everything outside the repository only
/// ever sees plain models.
class EntriesRepo {
  EntriesRepo({required EntriesDao dao, required PayloadCipher cipher})
    : _dao = dao,
      _cipher = cipher;

  final EntriesDao _dao;
  final PayloadCipher _cipher;

  Stream<List<EntryModel>> watchEntries() {
    return _dao.watchAll().asyncMap(_toModels).transform(_storageErrors());
  }

  Future<List<EntryModel>> getEntries() async {
    final rows = await _guard(_dao.getAll);
    return _guard(() => _toModels(rows));
  }

  /// Emits null once the entry has been deleted.
  Stream<EntryModel?> watchEntry(int id) {
    return _dao
        .watchById(id)
        .asyncMap((row) async => row == null ? null : _toModel(row))
        .transform(_storageErrors());
  }

  Future<int> addEntry(EntryDraftModel draft) {
    return _guard(() async {
      final encrypted = await _cipher.encrypt(draft.payload.trim());
      return _dao.insertAtEnd(
        draft.toInsertCompanion(encryptedPayload: encrypted),
      );
    });
  }

  Future<void> updateEntry(EntryDraftModel draft) async {
    final id = draft.id;
    if (id == null) throw const NotFoundException('entry without id');
    final changed = await _guard(() async {
      final encrypted = await _cipher.encrypt(draft.payload.trim());
      return _dao.updateById(
        id,
        draft.toUpdateCompanion(encryptedPayload: encrypted),
      );
    });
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

  /// Encrypts rows saved before encryption existed. Safe to run on every
  /// start: rows that are already encrypted are left alone.
  Future<void> encryptLegacyPayloads() async {
    await _guard(() async {
      final rows = await _dao.getAll();
      for (final row in rows.where(
        (row) => !_cipher.isEncrypted(row.payload),
      )) {
        await _dao.updatePayload(row.id, await _cipher.encrypt(row.payload));
      }
    });
  }

  /// Every entry as backup file text.
  Future<String> exportBackup() async {
    final entries = await getEntries();
    return EntriesBackupCodec.encode(entries);
  }

  /// Adds the entries of a backup that are not saved yet (same name and
  /// content) and returns how many were added.
  /// Throws [BackupFormatException] when [text] is not a backup.
  Future<int> restoreBackup(String text) async {
    final drafts = EntriesBackupCodec.decode(text);
    final existing = await getEntries();
    final known = {
      for (final entry in existing) _identity(entry.name, entry.payload),
    };
    final fresh = <EntryDraftModel>[];
    for (final draft in drafts) {
      if (known.add(_identity(draft.name, draft.payload))) fresh.add(draft);
    }
    await _guard(() async {
      final companions = [
        for (final draft in fresh)
          draft.toInsertCompanion(
            encryptedPayload: await _cipher.encrypt(draft.payload.trim()),
          ),
      ];
      await _dao.insertAllAtEnd(companions);
    });
    return fresh.length;
  }

  (String, String) _identity(String name, String payload) =>
      (name.trim(), payload.trim());

  Future<EntryModel> _toModel(EntryRow row) async =>
      row.toModel(payload: await _cipher.decrypt(row.payload));

  Future<List<EntryModel>> _toModels(List<EntryRow> rows) async => [
    for (final row in rows) await _toModel(row),
  ];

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
