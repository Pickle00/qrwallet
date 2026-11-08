import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:qrwallet/models/entry_model.dart';

part 'protected_entries_state.freezed.dart';

@freezed
sealed class ProtectedEntriesState with _$ProtectedEntriesState {
  const factory ProtectedEntriesState.initial() = ProtectedEntriesInitial;
  const factory ProtectedEntriesState.loading() = ProtectedEntriesLoading;
  const factory ProtectedEntriesState.success({
    required List<EntryModel> entries,
  }) = ProtectedEntriesSuccess;
  const factory ProtectedEntriesState.error({required String error}) =
      ProtectedEntriesError;
}
