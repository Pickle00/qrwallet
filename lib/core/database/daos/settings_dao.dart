import 'package:drift/drift.dart';
import 'package:qrwallet/core/database/app_database.dart';
import 'package:qrwallet/core/database/tables/app_settings_table.dart';

part 'settings_dao.g.dart';

@DriftAccessor(tables: [AppSettingsRows])
class SettingsDao extends DatabaseAccessor<AppDatabase>
    with _$SettingsDaoMixin {
  SettingsDao(super.attachedDatabase);

  /// Emits null until the user changes a preference for the first time.
  Stream<AppSettingsRow?> watch() => _row().watchSingleOrNull();

  Future<AppSettingsRow?> read() => _row().getSingleOrNull();

  Future<void> setBiometricLock(bool value) =>
      _write(AppSettingsRowsCompanion(biometricLock: Value(value)));

  Future<void> setBoostBrightness(bool value) =>
      _write(AppSettingsRowsCompanion(boostBrightness: Value(value)));

  Future<void> setKeepScreenOn(bool value) =>
      _write(AppSettingsRowsCompanion(keepScreenOn: Value(value)));

  Future<void> setThemeMode(String name) =>
      _write(AppSettingsRowsCompanion(themeMode: Value(name)));

  Future<void> clear() => delete(appSettingsRows).go();

  SimpleSelectStatement<$AppSettingsRowsTable, AppSettingsRow> _row() =>
      select(appSettingsRows)
        ..where((row) => row.id.equals(AppSettingsRows.singletonId));

  /// Creates the row on first use; later calls only touch the given columns.
  Future<void> _write(AppSettingsRowsCompanion change) {
    return into(appSettingsRows).insertOnConflictUpdate(
      change.copyWith(id: const Value(AppSettingsRows.singletonId)),
    );
  }
}
