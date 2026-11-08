import 'package:drift/drift.dart';
import 'package:qrwallet/core/database/app_database.dart';

/// Schema history. Every schema change bumps `AppDatabase.schemaVersion` and
/// adds a step here. Shipped steps are never edited.
///
/// - 1: entries table.
/// - 2: `protected` flag on entries, and the settings table.
/// - 3: `themeMode` in the settings table.
abstract final class AppMigrations {
  static MigrationStrategy strategy(AppDatabase database) {
    return MigrationStrategy(
      onCreate: (migrator) => migrator.createAll(),
      onUpgrade: (migrator, from, to) async {
        if (from < 2) {
          await migrator.addColumn(
            database.entryRows,
            database.entryRows.protected,
          );
          // Creates the settings table as it is today, theme column included.
          await migrator.createTable(database.appSettingsRows);
        } else if (from < 3) {
          await migrator.addColumn(
            database.appSettingsRows,
            database.appSettingsRows.themeMode,
          );
        }
      },
    );
  }
}
