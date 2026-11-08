import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/app_lock_bloc/app_lock_event.dart';
import 'package:qrwallet/blocs/app_lock_bloc/app_lock_state.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';
import 'package:qrwallet/core/errors/error_handler.dart';
import 'package:qrwallet/core/services/biometric_service.dart';
import 'package:qrwallet/core/services/screen_security_service.dart';
import 'package:qrwallet/repositories/settings_repo/settings_repo.dart';

/// Decides whether the app opens locked and runs the biometric check.
class AppLockBloc extends Bloc<AppLockEvent, AppLockState> {
  AppLockBloc({
    required SettingsRepo settingsRepo,
    required BiometricService biometric,
    required ScreenSecurityService security,
  }) : _settingsRepo = settingsRepo,
       _biometric = biometric,
       _security = security,
       super(const AppLockState.initial()) {
    on<AppLockStarted>(_onStarted);
    on<AppLockUnlockRequested>(_onUnlockRequested);
  }

  final SettingsRepo _settingsRepo;
  final BiometricService _biometric;
  final ScreenSecurityService _security;

  Future<void> _onStarted(
    AppLockStarted event,
    Emitter<AppLockState> emit,
  ) async {
    emit(const AppLockState.loading());
    try {
      final settings = await _settingsRepo.readSettings();
      await _security.setAppLockOn(enabled: settings.biometricLock);
      if (!settings.biometricLock) {
        emit(const AppLockState.success(locked: false));
        return;
      }
      emit(const AppLockState.success(locked: true));
    } on StorageException catch (e) {
      emit(
        AppLockState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: 'Could not check the app lock.',
          ),
        ),
      );
      return;
    }
    // Ask straight away so the owner does not have to tap first.
    await _authenticate(emit);
  }

  Future<void> _onUnlockRequested(
    AppLockUnlockRequested event,
    Emitter<AppLockState> emit,
  ) async {
    final current = state;
    if (current is! AppLockSuccess || !current.locked) return;
    await _authenticate(emit);
  }

  Future<void> _authenticate(Emitter<AppLockState> emit) async {
    try {
      final passed = await _biometric.authenticate(reason: 'Unlock QR Wallet');
      if (passed) emit(const AppLockState.success(locked: false));
    } on PlatformServiceException catch (e) {
      emit(
        AppLockState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: 'Could not check your biometrics.',
          ),
        ),
      );
      emit(const AppLockState.success(locked: true));
    }
  }
}
