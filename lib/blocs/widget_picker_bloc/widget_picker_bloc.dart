import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/widget_picker_bloc/widget_picker_event.dart';
import 'package:qrwallet/blocs/widget_picker_bloc/widget_picker_state.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';
import 'package:qrwallet/core/errors/error_handler.dart';
import 'package:qrwallet/core/services/quick_access_sync_service.dart';
import 'package:qrwallet/models/entry_kind.dart';
import 'package:qrwallet/repositories/entries_repo/entries_repo.dart';

/// Lets the owner choose which entries one home-screen widget shows.
class WidgetPickerBloc extends Bloc<WidgetPickerEvent, WidgetPickerState> {
  WidgetPickerBloc({
    required EntriesRepo repo,
    required QuickAccessSyncService widgetSync,
  }) : _repo = repo,
       _widgetSync = widgetSync,
       super(const WidgetPickerState.initial()) {
    on<WidgetPickerStarted>(_onStarted);
    on<WidgetPickerToggled>(_onToggled);
    on<WidgetPickerSaved>(_onSaved);
  }

  final EntriesRepo _repo;
  final QuickAccessSyncService _widgetSync;

  Future<void> _onStarted(
    WidgetPickerStarted event,
    Emitter<WidgetPickerState> emit,
  ) async {
    emit(const WidgetPickerState.loading());
    try {
      final entries = await _repo.getEntries();
      // Protected entries never reach a widget, so they are not offered.
      final candidates = entries
          .where(
            (entry) =>
                !entry.protected &&
                (!event.qrOnly || entry.kind == EntryKind.qr),
          )
          .toList();
      final stored = await _widgetSync.readSelection(event.widgetId);
      final selectedIds = candidates
          .where(
            (entry) =>
                stored == null ? entry.pinned : stored.contains(entry.id),
          )
          .map((entry) => entry.id)
          .toList();
      emit(
        WidgetPickerState.success(
          widgetId: event.widgetId,
          candidates: candidates,
          selectedIds: selectedIds,
          canSave: selectedIds.isNotEmpty,
        ),
      );
    } on StorageException catch (e) {
      emit(
        WidgetPickerState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: 'Could not load your entries.',
          ),
        ),
      );
    } on PlatformServiceException catch (e) {
      emit(
        WidgetPickerState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: 'Could not read this widget.',
          ),
        ),
      );
    }
  }

  void _onToggled(WidgetPickerToggled event, Emitter<WidgetPickerState> emit) {
    final current = state;
    if (current is! WidgetPickerSuccess) return;
    final selectedIds = current.selectedIds.contains(event.id)
        ? current.selectedIds.where((id) => id != event.id).toList()
        : [...current.selectedIds, event.id];
    emit(
      current.copyWith(
        selectedIds: selectedIds,
        canSave: selectedIds.isNotEmpty,
      ),
    );
  }

  Future<void> _onSaved(
    WidgetPickerSaved event,
    Emitter<WidgetPickerState> emit,
  ) async {
    final current = state;
    if (current is! WidgetPickerSuccess || !current.canSave) return;
    try {
      // Keep the app's order so the widget cycles the way the list reads.
      final ordered = current.candidates
          .map((entry) => entry.id)
          .where(current.selectedIds.contains)
          .toList();
      await _widgetSync.saveSelection(current.widgetId, ordered);
      emit(const WidgetPickerState.saved());
    } on PlatformServiceException catch (e) {
      emit(
        WidgetPickerState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: 'Could not update the widget.',
          ),
        ),
      );
      emit(current);
    }
  }
}
