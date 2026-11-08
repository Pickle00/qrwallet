import 'package:freezed_annotation/freezed_annotation.dart';

part 'protected_entries_event.freezed.dart';

@freezed
sealed class ProtectedEntriesEvent with _$ProtectedEntriesEvent {
  const factory ProtectedEntriesEvent.started() = ProtectedEntriesStarted;
  const factory ProtectedEntriesEvent.toggled({
    required int id,
    required bool protected,
  }) = ProtectedEntriesToggled;
}
