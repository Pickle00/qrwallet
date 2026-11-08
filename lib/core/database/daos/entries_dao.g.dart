// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'entries_dao.dart';

// ignore_for_file: type=lint
mixin _$EntriesDaoMixin on DatabaseAccessor<AppDatabase> {
  $EntryRowsTable get entryRows => attachedDatabase.entryRows;
  EntriesDaoManager get managers => EntriesDaoManager(this);
}

class EntriesDaoManager {
  final _$EntriesDaoMixin _db;
  EntriesDaoManager(this._db);
  $$EntryRowsTableTableManager get entryRows =>
      $$EntryRowsTableTableManager(_db.attachedDatabase, _db.entryRows);
}
