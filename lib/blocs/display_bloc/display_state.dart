import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:qrwallet/models/entry_model.dart';

part 'display_state.freezed.dart';

/// One-shot message for the screen to show once, such as a snackbar.
enum DisplayNotice { copied }

@freezed
sealed class DisplayState with _$DisplayState {
  const factory DisplayState.initial() = DisplayInitial;
  const factory DisplayState.loading() = DisplayLoading;

  /// [notice] is set for a single emission, then cleared.
  const factory DisplayState.success({
    required EntryModel entry,
    DisplayNotice? notice,
  }) = DisplaySuccess;

  /// A protected entry waits for the owner to pass the biometric check.
  const factory DisplayState.locked({required EntryModel entry}) =
      DisplayLocked;

  /// The entry was removed, so the screen should close.
  const factory DisplayState.deleted() = DisplayDeleted;

  const factory DisplayState.error({required String error}) = DisplayError;
}
