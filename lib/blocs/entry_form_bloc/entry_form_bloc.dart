import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qrwallet/blocs/entry_form_bloc/entry_form_event.dart';
import 'package:qrwallet/blocs/entry_form_bloc/entry_form_state.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';
import 'package:qrwallet/core/errors/error_handler.dart';
import 'package:qrwallet/core/services/clipboard_service.dart';
import 'package:qrwallet/models/entry_color.dart';
import 'package:qrwallet/models/entry_draft_model.dart';
import 'package:qrwallet/models/entry_group.dart';
import 'package:qrwallet/models/entry_kind.dart';
import 'package:qrwallet/repositories/entries_repo/entries_repo.dart';

class EntryFormBloc extends Bloc<EntryFormEvent, EntryFormState> {
  EntryFormBloc({
    required EntriesRepo repo,
    required ClipboardService clipboard,
  }) : _repo = repo,
       _clipboard = clipboard,
       super(const EntryFormState.initial()) {
    on<EntryFormStarted>(_onStarted);
    on<EntryFormNameChanged>(
      (event, emit) => _edit(emit, (draft) => draft.copyWith(name: event.name)),
    );
    on<EntryFormPayloadChanged>(
      (event, emit) =>
          _edit(emit, (draft) => draft.copyWith(payload: event.payload)),
    );
    on<EntryFormEmojiChanged>(
      (event, emit) =>
          _edit(emit, (draft) => draft.copyWith(emoji: event.emoji)),
    );
    on<EntryFormColorChanged>(
      (event, emit) =>
          _edit(emit, (draft) => draft.copyWith(color: event.color)),
    );
    on<EntryFormGroupChanged>(
      (event, emit) =>
          _edit(emit, (draft) => draft.copyWith(group: event.group)),
    );
    on<EntryFormPinnedChanged>(
      (event, emit) =>
          _edit(emit, (draft) => draft.copyWith(pinned: event.pinned)),
    );
    on<EntryFormPasteRequested>(_onPasteRequested);
    on<EntryFormSubmitted>(_onSubmitted);
  }

  final EntriesRepo _repo;
  final ClipboardService _clipboard;

  static const Map<EntryKind, String> _defaultEmoji = {
    EntryKind.qr: '💳',
    EntryKind.link: '🔗',
    EntryKind.text: '✉️',
  };

  void _onStarted(EntryFormStarted event, Emitter<EntryFormState> emit) {
    final existing = event.existing;
    final draft = existing == null
        ? EntryDraftModel(
            name: '',
            emoji: _defaultEmoji[event.kind],
            color: EntryColor.slate,
            payload: event.payload ?? '',
            kind: event.kind,
            group: EntryGroup.pay,
            pinned: false,
          )
        : EntryDraftModel(
            id: existing.id,
            name: existing.name,
            emoji: existing.emoji,
            color: existing.color,
            payload: existing.payload,
            kind: existing.kind,
            group: existing.group,
            pinned: existing.pinned,
            protected: existing.protected,
          );
    emit(EntryFormState.success(draft: draft, canSave: _canSave(draft)));
  }

  void _edit(
    Emitter<EntryFormState> emit,
    EntryDraftModel Function(EntryDraftModel draft) change,
  ) {
    final current = state;
    if (current is! EntryFormSuccess) return;
    final draft = change(current.draft);
    emit(EntryFormState.success(draft: draft, canSave: _canSave(draft)));
  }

  Future<void> _onPasteRequested(
    EntryFormPasteRequested event,
    Emitter<EntryFormState> emit,
  ) async {
    final current = state;
    if (current is! EntryFormSuccess) return;
    try {
      final text = (await _clipboard.readText())?.trim();
      if (text == null || text.isEmpty) {
        emit(
          EntryFormState.error(
            error: ErrorHandler.formatError(
              const PlatformServiceException('Clipboard has no text'),
              customMessage: 'The clipboard has no text.',
            ),
          ),
        );
        emit(current);
        return;
      }
      _edit(emit, (draft) => draft.copyWith(payload: text));
    } on PlatformServiceException catch (e) {
      emit(
        EntryFormState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: 'Could not read the clipboard.',
          ),
        ),
      );
      emit(current);
    }
  }

  Future<void> _onSubmitted(
    EntryFormSubmitted event,
    Emitter<EntryFormState> emit,
  ) async {
    final current = state;
    if (current is! EntryFormSuccess || !current.canSave) return;
    emit(const EntryFormState.loading());
    try {
      if (current.draft.id == null) {
        await _repo.addEntry(current.draft);
      } else {
        await _repo.updateEntry(current.draft);
      }
      emit(const EntryFormState.saved());
    } on StorageException catch (e) {
      emit(
        EntryFormState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: 'Could not save this entry.',
          ),
        ),
      );
      emit(current);
    } on NotFoundException catch (e) {
      emit(
        EntryFormState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: 'This entry no longer exists.',
          ),
        ),
      );
      emit(current);
    }
  }

  bool _canSave(EntryDraftModel draft) =>
      draft.name.trim().isNotEmpty && draft.payload.trim().isNotEmpty;
}
