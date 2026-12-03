import 'package:get_it/get_it.dart';
import 'package:qrwallet/blocs/app_lock_bloc/app_lock_bloc.dart';
import 'package:qrwallet/blocs/display_bloc/display_bloc.dart';
import 'package:qrwallet/blocs/entry_form_bloc/entry_form_bloc.dart';
import 'package:qrwallet/blocs/home_bloc/home_bloc.dart';
import 'package:qrwallet/blocs/protected_entries_bloc/protected_entries_bloc.dart';
import 'package:qrwallet/blocs/scan_bloc/scan_bloc.dart';
import 'package:qrwallet/blocs/settings_bloc/settings_bloc.dart';
import 'package:qrwallet/blocs/theme_bloc/theme_bloc.dart';
import 'package:qrwallet/blocs/widget_picker_bloc/widget_picker_bloc.dart';
import 'package:qrwallet/core/database/app_database.dart';
import 'package:qrwallet/core/services/backup_file_service.dart';
import 'package:qrwallet/core/services/biometric_service.dart';
import 'package:qrwallet/core/services/clipboard_service.dart';
import 'package:qrwallet/core/services/payload_cipher.dart';
import 'package:qrwallet/core/services/qr_import_service.dart';
import 'package:qrwallet/core/services/screen_display_service.dart';
import 'package:qrwallet/core/services/screen_security_service.dart';
import 'package:qrwallet/core/services/share_service.dart';
import 'package:qrwallet/core/services/quick_access_sync_service.dart';
import 'package:qrwallet/repositories/entries_repo/entries_repo.dart';
import 'package:qrwallet/repositories/settings_repo/settings_repo.dart';

final GetIt sl = GetIt.instance;

/// Registers every dependency once at startup.
void configureDependencies() {
  sl
    // Storage
    ..registerLazySingleton<AppDatabase>(AppDatabase.new)
    ..registerLazySingleton(PayloadCipher.new)
    ..registerLazySingleton(
      () => EntriesRepo(dao: sl<AppDatabase>().entriesDao, cipher: sl()),
    )
    ..registerLazySingleton(
      () => SettingsRepo(dao: sl<AppDatabase>().settingsDao),
    )
    // Services
    ..registerLazySingleton(BackupFileService.new)
    ..registerLazySingleton(BiometricService.new)
    ..registerLazySingleton(ClipboardService.new)
    ..registerLazySingleton(ShareService.new)
    ..registerLazySingleton(ScreenDisplayService.new)
    ..registerLazySingleton(ScreenSecurityService.new)
    ..registerLazySingleton(QrImportService.new)
    ..registerLazySingleton(() => QuickAccessSyncService(repo: sl()))
    // BLoCs
    ..registerFactory(() => ThemeBloc(settingsRepo: sl()))
    ..registerFactory(() => WidgetPickerBloc(repo: sl(), widgetSync: sl()))
    ..registerFactory(
      () => AppLockBloc(settingsRepo: sl(), biometric: sl(), security: sl()),
    )
    ..registerFactory(() => HomeBloc(repo: sl()))
    ..registerFactory(
      () => SettingsBloc(
        settingsRepo: sl(),
        entriesRepo: sl(),
        biometric: sl(),
        backupFile: sl(),
        security: sl(),
      ),
    )
    ..registerFactory(() => ProtectedEntriesBloc(repo: sl(), biometric: sl()))
    ..registerFactory(() => ScanBloc(importService: sl()))
    ..registerFactory(() => EntryFormBloc(repo: sl(), clipboard: sl()))
    ..registerFactory(
      () => DisplayBloc(
        repo: sl(),
        settingsRepo: sl(),
        biometric: sl(),
        clipboard: sl(),
        share: sl(),
        screenDisplay: sl(),
        security: sl(),
      ),
    );
}
