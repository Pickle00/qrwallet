import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:qrwallet/models/entry_group.dart';
import 'package:qrwallet/models/entry_model.dart';

part 'home_state.freezed.dart';

@freezed
sealed class HomeState with _$HomeState {
  const factory HomeState.initial() = HomeInitial;
  const factory HomeState.loading() = HomeLoading;
  const factory HomeState.success({
    /// Every saved entry, so a tab or query change can re-filter locally.
    required List<EntryModel> entries,

    /// Null while the "All" tab is selected.
    required EntryGroup? group,
    required bool searching,
    required String query,

    /// Pinned entries of the selected tab; empty while a query is active.
    required List<EntryModel> pinned,

    /// Entries under the pinned section, or the matches of an active query.
    required List<EntryModel> listed,

    /// Entries in the selected tab, or the number of matches for a query.
    required int total,
  }) = HomeSuccess;
  const factory HomeState.error({required String error}) = HomeError;
}
