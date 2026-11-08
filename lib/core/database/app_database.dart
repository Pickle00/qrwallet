import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:qrwallet/core/database/daos/entries_dao.dart';
import 'package:qrwallet/core/database/daos/settings_dao.dart';
import 'package:qrwallet/core/database/migrations/app_migrations.dart';
import 'package:qrwallet/core/database/tables/app_settings_table.dart';
import 'package:qrwallet/core/database/tables/entry_rows_table.dart';
import 'package:qrwallet/models/entry_color.dart';
import 'package:qrwallet/models/entry_group.dart';
import 'package:qrwallet/models/entry_kind.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [EntryRows, AppSettingsRows],
  daos: [EntriesDao, SettingsDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'qr_wallet'));

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => AppMigrations.strategy(this);
}
