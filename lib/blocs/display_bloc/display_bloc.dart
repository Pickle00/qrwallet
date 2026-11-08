import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/display_bloc/display_event.dart';
import 'package:qrwallet/blocs/display_bloc/display_state.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';
import 'package:qrwallet/core/errors/error_handler.dart';
import 'package:qrwallet/core/services/biometric_service.dart';
import 'package:qrwallet/core/services/clipboard_service.dart';
import 'package:qrwallet/core/services/screen_display_service.dart';
import 'package:qrwallet/core/services/screen_security_service.dart';
import 'package:qrwallet/core/services/share_service.dart';
import 'package:qrwallet/repositories/entries_repo/entries_repo.dart';
import 'package:qrwallet/repositories/settings_repo/settings_repo.dart';

class DisplayBloc extends Bloc<DisplayEvent, DisplayState> {
  DisplayBloc({
    required EntriesRepo repo,
    required SettingsRepo settingsRepo,
    required BiometricService biometric,
    required ClipboardService clipboard,
    required ShareService share,
    required ScreenDisplayService screenDisplay,
    required ScreenSecurityService security,
  }) : _repo = repo,
       _settingsRepo = settingsRepo,
       _biometric = biometric,
       _clipboard = clipboard,
       _share = share,
       _screenDisplay = screenDisplay,
       _security = security,
       super(const DisplayState.initial()) {
    on<DisplayStarted>(_onStarted);
    on<DisplayUnlockRequested>(_onUnlockRequested);
    on<DisplayCopyRequested>(_onCopyRequested);
    on<DisplayShareRequested>(_onShareRequested);
    on<DisplayPinToggled>(_onPinToggled);
    on<DisplayDeleteRequested>(_onDeleteRequested);
  }

  final EntriesRepo _repo;
  final SettingsRepo _settingsRepo;
  final BiometricService _biometric;
  final ClipboardService _clipboard;
  final ShareService _share;
  final ScreenDisplayService _screenDisplay;
  final ScreenSecurityService _security;

  /// True while this screen has asked for screenshots to be blocked.
  bool _holdingSecurity = false;

  Future<void> _onStarted(
    DisplayStarted event,
    Emitter<DisplayState> emit,
  ) async {
    emit(const DisplayState.loading());
    try {
      final settings = await _settingsRepo.readSettings();
      await _screenDisplay.boost(
        maxBrightness: settings.boostBrightness,
        keepAwake: settings.keepScreenOn,
      );
    } on StorageException catch (e) {
      emit(
        DisplayState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: 'Could not open this QR.',
          ),
        ),
      );
      return;
    }
    await emit.forEach(
      _repo.watchEntry(event.id),
      onData: (entry) {
        if (entry == null) return const DisplayState.deleted();
        if (entry.protected && !_holdingSecurity) {
          _holdingSecurity = true;
          unawaited(_security.holdForProtectedEntry());
        }
        // Once unlocked, later changes to the entry keep it on screen.
        if (entry.protected && state is! DisplaySuccess) {
          return DisplayState.locked(entry: entry);
        }
        return DisplayState.success(entry: entry);
      },
      onError: (error, _) => DisplayState.error(
        error: ErrorHandler.formatError(
          error,
          customMessage: 'Could not open this QR.',
        ),
      ),
    );
  }

  Future<void> _onUnlockRequested(
    DisplayUnlockRequested event,
    Emitter<DisplayState> emit,
  ) async {
    final current = state;
    if (current is! DisplayLocked) return;
    try {
      final passed = await _biometric.authenticate(
        reason: 'Unlock ${current.entry.name}',
      );
      if (passed) emit(DisplayState.success(entry: current.entry));
    } on PlatformServiceException catch (e) {
      emit(
        DisplayState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: 'Could not check your biometrics.',
          ),
        ),
      );
      emit(current);
    }
  }

  Future<void> _onCopyRequested(
    DisplayCopyRequested event,
    Emitter<DisplayState> emit,
  ) async {
    final current = state;
    if (current is! DisplaySuccess) return;
    try {
      await _clipboard.copy(current.entry.payload);
      emit(current.copyWith(notice: DisplayNotice.copied));
      emit(current.copyWith(notice: null));
    } on PlatformServiceException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'Could not copy to the clipboard.',
      );
    }
  }

  Future<void> _onShareRequested(
    DisplayShareRequested event,
    Emitter<DisplayState> emit,
  ) async {
    final current = state;
    if (current is! DisplaySuccess) return;
    try {
      await _share.shareText(current.entry.payload);
    } on PlatformServiceException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'Could not open the share sheet.',
      );
    }
  }

  Future<void> _onPinToggled(
    DisplayPinToggled event,
    Emitter<DisplayState> emit,
  ) async {
    final current = state;
    if (current is! DisplaySuccess) return;
    try {
      await _repo.setPinned(current.entry.id, pinned: !current.entry.pinned);
    } on StorageException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'Could not change the pin.',
      );
    } on NotFoundException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'This entry no longer exists.',
      );
    }
  }

  Future<void> _onDeleteRequested(
    DisplayDeleteRequested event,
    Emitter<DisplayState> emit,
  ) async {
    final current = state;
    if (current is! DisplaySuccess) return;
    try {
      await _repo.deleteEntry(current.entry.id);
    } on StorageException catch (e) {
      _failAndRestore(
        emit,
        current,
        e,
        customMessage: 'Could not delete this entry.',
      );
    }
  }

  void _failAndRestore(
    Emitter<DisplayState> emit,
    DisplaySuccess previous,
    Object error, {
    required String customMessage,
  }) {
    emit(
      DisplayState.error(
        error: ErrorHandler.formatError(error, customMessage: customMessage),
      ),
    );
    emit(previous);
  }

  @override
  Future<void> close() async {
    await _screenDisplay.restore();
    if (_holdingSecurity) await _security.releaseProtectedEntry();
    return super.close();
  }
}
