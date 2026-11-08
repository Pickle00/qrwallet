import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_lock_event.freezed.dart';

@freezed
sealed class AppLockEvent with _$AppLockEvent {
  const factory AppLockEvent.started() = AppLockStarted;
  const factory AppLockEvent.unlockRequested() = AppLockUnlockRequested;
}
