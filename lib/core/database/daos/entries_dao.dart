import 'package:drift/drift.dart';
import 'package:qrwallet/core/database/app_database.dart';
import 'package:qrwallet/core/database/tables/entry_rows_table.dart';

part 'entries_dao.g.dart';

@DriftAccessor(tables: [EntryRows])
class EntriesDao extends DatabaseAccessor<AppDatabase> with _$EntriesDaoMixin {
  EntriesDao(super.attachedDatabase);

  Stream<List<EntryRow>> watchAll() {
    final query = select(entryRows)
      ..orderBy([(row) => OrderingTerm.asc(row.sortOrder)]);
    return query.watch();
  }

  Future<List<EntryRow>> getAll() {
    final query = select(entryRows)
      ..orderBy([(row) => OrderingTerm.asc(row.sortOrder)]);
    return query.get();
  }

  Stream<EntryRow?> watchById(int id) {
    final query = select(entryRows)..where((row) => row.id.equals(id));
    return query.watchSingleOrNull();
  }

  /// Inserts [entry] after every existing row and returns the new id.
  Future<int> insertAtEnd(EntryRowsCompanion entry) {
    return transaction(() async {
      final maxOrder = entryRows.sortOrder.max();
      final current = await (selectOnly(
        entryRows,
      )..addColumns([maxOrder])).map((row) => row.read(maxOrder)).getSingle();
      return into(
        entryRows,
      ).insert(entry.copyWith(sortOrder: Value((current ?? -1) + 1)));
    });
  }

  /// Returns how many rows were changed.
  Future<int> updateById(int id, EntryRowsCompanion entry) {
    return (update(entryRows)..where((row) => row.id.equals(id))).write(entry);
  }

  Future<int> setPinned(int id, {required bool pinned}) {
    return (update(entryRows)..where((row) => row.id.equals(id))).write(
      EntryRowsCompanion(pinned: Value(pinned)),
    );
  }

  Future<int> updatePayload(int id, String payload) {
    return (update(entryRows)..where((row) => row.id.equals(id))).write(
      EntryRowsCompanion(payload: Value(payload)),
    );
  }

  Future<int> setProtected(int id, {required bool protected}) {
    return (update(entryRows)..where((row) => row.id.equals(id))).write(
      EntryRowsCompanion(protected: Value(protected)),
    );
  }

  /// Inserts every entry after the existing rows, all or none.
  Future<void> insertAllAtEnd(List<EntryRowsCompanion> entries) {
    return transaction(() async {
      for (final entry in entries) {
        await insertAtEnd(entry);
      }
    });
  }

  Future<int> deleteAll() => delete(entryRows).go();

  Future<int> deleteById(int id) {
    return (delete(entryRows)..where((row) => row.id.equals(id))).go();
  }
}
