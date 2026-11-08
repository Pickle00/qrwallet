import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:qrwallet/models/entry_group.dart';
import 'package:qrwallet/models/entry_model.dart';

part 'home_event.freezed.dart';

@freezed
sealed class HomeEvent with _$HomeEvent {
  const factory HomeEvent.started() = HomeStarted;

  /// A null [group] shows every group.
  const factory HomeEvent.groupSelected({required EntryGroup? group}) =
      HomeGroupSelected;
  const factory HomeEvent.searchToggled() = HomeSearchToggled;
  const factory HomeEvent.queryChanged({required String query}) =
      HomeQueryChanged;
  const factory HomeEvent.entryPinToggled({required EntryModel entry}) =
      HomeEntryPinToggled;
  const factory HomeEvent.entryDeleted({required int id}) = HomeEntryDeleted;
}
