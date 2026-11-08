import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:qrwallet/models/app_theme_mode.dart';

part 'settings_event.freezed.dart';

@freezed
sealed class SettingsEvent with _$SettingsEvent {
  const factory SettingsEvent.started() = SettingsStarted;
  const factory SettingsEvent.biometricLockToggled({required bool enabled}) =
      SettingsBiometricLockToggled;
  const factory SettingsEvent.boostBrightnessToggled({required bool enabled}) =
      SettingsBoostBrightnessToggled;
  const factory SettingsEvent.keepScreenOnToggled({required bool enabled}) =
      SettingsKeepScreenOnToggled;
  const factory SettingsEvent.themeModeSelected({required AppThemeMode mode}) =
      SettingsThemeModeSelected;
  const factory SettingsEvent.backupRequested() = SettingsBackupRequested;
  const factory SettingsEvent.restoreRequested() = SettingsRestoreRequested;
  const factory SettingsEvent.deleteAllRequested() = SettingsDeleteAllRequested;
}
