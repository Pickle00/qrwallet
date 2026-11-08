import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:qrwallet/models/entry_draft_model.dart';

part 'entry_form_state.freezed.dart';

@freezed
sealed class EntryFormState with _$EntryFormState {
  const factory EntryFormState.initial() = EntryFormInitial;

  /// The entry is being written to storage.
  const factory EntryFormState.loading() = EntryFormLoading;

  /// The form is open. [canSave] is true when the required fields are filled.
  const factory EntryFormState.success({
    required EntryDraftModel draft,
    required bool canSave,
  }) = EntryFormSuccess;

  /// The entry was written; the screen can close.
  const factory EntryFormState.saved() = EntryFormSaved;

  /// A paste or save failed. The form state is restored right after.
  const factory EntryFormState.error({required String error}) = EntryFormError;
}
