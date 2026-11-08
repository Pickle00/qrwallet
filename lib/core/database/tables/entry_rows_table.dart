import 'package:drift/drift.dart';
import 'package:qrwallet/models/entry_color.dart';
import 'package:qrwallet/models/entry_group.dart';
import 'package:qrwallet/models/entry_kind.dart';

@DataClassName('EntryRow')
class EntryRows extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get emoji => text().nullable()();
  TextColumn get color => textEnum<EntryColor>()();
  TextColumn get payload => text()();
  TextColumn get kind => textEnum<EntryKind>()();
  TextColumn get entryGroup => textEnum<EntryGroup>()();
  BoolColumn get pinned => boolean().withDefault(const Constant(false))();
  BoolColumn get protected => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer()();
  DateTimeColumn get createdAt => dateTime()();
}
