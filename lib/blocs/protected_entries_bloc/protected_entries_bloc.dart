import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/protected_entries_bloc/protected_entries_event.dart';
import 'package:qrwallet/blocs/protected_entries_bloc/protected_entries_state.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';
import 'package:qrwallet/core/errors/error_handler.dart';
import 'package:qrwallet/core/services/biometric_service.dart';
import 'package:qrwallet/models/entry_model.dart';
import 'package:qrwallet/repositories/entries_repo/entries_repo.dart';

class ProtectedEntriesBloc
    extends Bloc<ProtectedEntriesEvent, ProtectedEntriesState> {
  ProtectedEntriesBloc({
    required EntriesRepo repo,
    required BiometricService biometric,
  }) : _repo = repo,
       _biometric = biometric,
       super(const ProtectedEntriesState.initial()) {
    on<ProtectedEntriesStarted>(_onStarted);
    on<ProtectedEntriesToggled>(_onToggled);
  }

  final EntriesRepo _repo;
  final BiometricService _biometric;

  Future<void> _onStarted(
    ProtectedEntriesStarted event,
    Emitter<ProtectedEntriesState> emit,
  ) async {
    emit(const ProtectedEntriesState.loading());
    await emit.forEach<List<EntryModel>>(
      _repo.watchEntries(),
      onData: (entries) => ProtectedEntriesState.success(entries: entries),
      onError: (error, _) => ProtectedEntriesState.error(
        error: ErrorHandler.formatError(
          error,
          customMessage: 'Could not load your entries.',
        ),
      ),
    );
  }

  Future<void> _onToggled(
    ProtectedEntriesToggled event,
    Emitter<ProtectedEntriesState> emit,
  ) async {
    final current = state;
    if (current is! ProtectedEntriesSuccess) return;
    try {
      if (event.protected && !await _biometric.isAvailable()) {
        _failAndRestore(
          emit,
          current,
          const PlatformServiceException('No screen lock or biometrics'),
          customMessage: 'Set up a screen lock or fingerprint first.',
        );
        return;
      }
      await _repo.setProtected(event.id, protected: event.protected);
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
        customMessage: 'Could not change this entry.',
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

  void _failAndRestore(
    Emitter<ProtectedEntriesState> emit,
    ProtectedEntriesSuccess previous,
    Object error, {
    required String customMessage,
  }) {
    emit(
      ProtectedEntriesState.error(
        error: ErrorHandler.formatError(error, customMessage: customMessage),
      ),
    );
    emit(previous);
  }
}
