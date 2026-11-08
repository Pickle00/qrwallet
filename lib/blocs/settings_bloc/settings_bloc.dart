import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/settings_bloc/settings_event.dart';
import 'package:qrwallet/blocs/settings_bloc/settings_state.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';
import 'package:qrwallet/core/errors/error_handler.dart';
import 'package:qrwallet/core/services/backup_file_service.dart';
import 'package:qrwallet/core/services/biometric_service.dart';
import 'package:qrwallet/core/services/screen_security_service.dart';
import 'package:qrwallet/models/app_settings_model.dart';
import 'package:qrwallet/repositories/entries_repo/entries_repo.dart';
import 'package:qrwallet/repositories/settings_repo/settings_repo.dart';
import 'package:rxdart/rxdart.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc({
    required SettingsRepo settingsRepo,
    required EntriesRepo entriesRepo,
    required BiometricService biometric,
    required BackupFileService backupFile,
    required ScreenSecurityService security,
  }) : _settingsRepo = settingsRepo,
       _entriesRepo = entriesRepo,
       _biometric = biometric,
       _backupFile = backupFile,
       _security = security,
       super(const SettingsState.initial()) {
    on<SettingsStarted>(_onStarted);
    on<SettingsBiometricLockToggled>(_onBiometricLockToggled);
    on<SettingsBoostBrightnessToggled>(
      (event, emit) => _change(
        emit,
        () => _settingsRepo.setBoostBrightness(enabled: event.enabled),
      ),
    );
    on<SettingsKeepScreenOnToggled>(
      (event, emit) => _change(
        emit,
        () => _settingsRepo.setKeepScreenOn(enabled: event.enabled),
      ),
    );
    on<SettingsThemeModeSelected>(
      (event, emit) =>
          _change(emit, () => _settingsRepo.setThemeMode(event.mode)),
    );
    on<SettingsBackupRequested>(_onBackupRequested);
    on<SettingsRestoreRequested>(_onRestoreRequested);
    on<SettingsDeleteAllRequested>(_onDeleteAllRequested);
  }

  static const String _backupFileName = 'qr-wallet-backup.json';

  final SettingsRepo _settingsRepo;
  final EntriesRepo _entriesRepo;
  final BiometricService _biometric;
  final BackupFileService _backupFile;
  final ScreenSecurityService _security;

  Future<void> _onStarted(
    SettingsStarted event,
    Emitter<SettingsState> emit,
  ) async {
    emit(const SettingsState.loading());
    final protectedCounts = _entriesRepo.watchEntries().map(
      (entries) => entries.where((entry) => entry.protected).length,
    );
    await emit.forEach<(AppSettingsModel, int)>(
      Rx.combineLatest2(
        _settingsRepo.watchSettings(),
        protectedCounts,
        (settings, count) => (settings, count),
      ),
      onData: (data) {
        final current = state;
        return SettingsState.success(
          settings: data.$1,
          protectedCount: data.$2,
          busy: current is SettingsSuccess && current.busy,
        );
      },
      onError: (error, _) => SettingsState.error(
        error: ErrorHandler.formatError(
          error,
          customMessage: 'Could not load your settings.',
        ),
      ),
    );
  }

  Future<void> _onBiometricLockToggled(
    SettingsBiometricLockToggled event,
    Emitter<SettingsState> emit,
  ) async {
    final current = state;
    if (current is! SettingsSuccess) return;
    try {
      if (!await _biometric.isAvailable()) {
        _failAndRestore(
          emit,
          current,
          const PlatformServiceException('No screen lock or biometrics'),
          customMessage: 'Set up a screen lock or fingerprint first.',
        );
        return;
      }
      // Turning the lock on or off both need the owner to be present.
      final confirmed = await _biometric.authenticate(
        reason: event.enabled
            ? 'Confirm it is you to turn on the app lock'
            : 'Confirm it is you to turn off the app lock',
      );
      if (!confirmed) return;
      await _settingsRepo.setBiometricLock(enabled: event.enabled);
      await _security.setAppLockOn(enabled: event.enabled);
    } on PlatformServiceException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'Could not check your biometrics.',
      );
    } on StorageException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'Could not save this setting.',
      );
    }
  }

  Future<void> _onBackupRequested(
    SettingsBackupRequested event,
    Emitter<SettingsState> emit,
  ) async {
    final current = state;
    if (current is! SettingsSuccess || current.busy) return;
    emit(current.copyWith(busy: true));
    try {
      final text = await _entriesRepo.exportBackup();
      final saved = await _backupFile.save(
        fileName: _backupFileName,
        text: text,
      );
      _finish(emit, current, saved ? SettingsNotice.backupSaved : null);
    } on StorageException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'Could not read your entries for the backup.',
      );
    } on PlatformServiceException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'Could not save the backup file.',
      );
    }
  }

  Future<void> _onRestoreRequested(
    SettingsRestoreRequested event,
    Emitter<SettingsState> emit,
  ) async {
    final current = state;
    if (current is! SettingsSuccess || current.busy) return;
    emit(current.copyWith(busy: true));
    try {
      final text = await _backupFile.pickText();
      if (text == null) {
        _finish(emit, current, null);
        return;
      }
      final added = await _entriesRepo.restoreBackup(text);
      _finish(
        emit,
        current,
        added == 0
            ? SettingsNotice.nothingToRestore
            : SettingsNotice.backupRestored,
      );
    } on BackupFormatException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'That file is not a QR Wallet backup.',
      );
    } on StorageException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'Could not restore the backup.',
      );
    } on PlatformServiceException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'Could not open the backup file.',
      );
    }
  }

  Future<void> _onDeleteAllRequested(
    SettingsDeleteAllRequested event,
    Emitter<SettingsState> emit,
  ) async {
    final current = state;
    if (current is! SettingsSuccess || current.busy) return;
    emit(current.copyWith(busy: true));
    try {
      await _entriesRepo.deleteAll();
      _finish(emit, current, SettingsNotice.dataDeleted);
    } on StorageException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'Could not delete your data.',
      );
    }
  }

  Future<void> _change(
    Emitter<SettingsState> emit,
    Future<void> Function() action,
  ) async {
    final current = state;
    if (current is! SettingsSuccess) return;
    try {
      await action();
    } on StorageException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'Could not save this setting.',
      );
    }
  }

  /// Ends a long action, showing [notice] once when there is one. The settings
  /// stream may have emitted meanwhile, so the latest state is the base.
  void _finish(
    Emitter<SettingsState> emit,
    SettingsSuccess fallback,
    SettingsNotice? notice,
  ) {
    final latest = state is SettingsSuccess
        ? state as SettingsSuccess
        : fallback;
    emit(latest.copyWith(busy: false, notice: notice));
    if (notice != null) emit(latest.copyWith(busy: false, notice: null));
  }

  void _failAndRestore(
    Emitter<SettingsState> emit,
    SettingsSuccess previous,
    Object error, {
    required String customMessage,
  }) {
    emit(
      SettingsState.error(
        error: ErrorHandler.formatError(error, customMessage: customMessage),
      ),
    );
    emit(previous.copyWith(busy: false, notice: null));
  }
}
