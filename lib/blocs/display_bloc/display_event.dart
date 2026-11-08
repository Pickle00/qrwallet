import 'package:freezed_annotation/freezed_annotation.dart';

part 'display_event.freezed.dart';

@freezed
sealed class DisplayEvent with _$DisplayEvent {
  const factory DisplayEvent.started({required int id}) = DisplayStarted;
  const factory DisplayEvent.unlockRequested() = DisplayUnlockRequested;
  const factory DisplayEvent.copyRequested() = DisplayCopyRequested;
  const factory DisplayEvent.shareRequested() = DisplayShareRequested;
  const factory DisplayEvent.pinToggled() = DisplayPinToggled;
  const factory DisplayEvent.deleteRequested() = DisplayDeleteRequested;
}
