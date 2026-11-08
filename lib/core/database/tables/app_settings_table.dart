import 'package:drift/drift.dart';

/// Holds a single row, [singletonId], with the app's preferences.
@DataClassName('AppSettingsRow')
class AppSettingsRows extends Table {
  static const int singletonId = 1;

  IntColumn get id => integer()();
  BoolColumn get biometricLock =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get boostBrightness =>
      boolean().withDefault(const Constant(true))();
  BoolColumn get keepScreenOn => boolean().withDefault(const Constant(true))();

  /// Name of an `AppThemeMode`.
  TextColumn get themeMode => text().withDefault(const Constant('light'))();

  @override
  Set<Column> get primaryKey => {id};
}
