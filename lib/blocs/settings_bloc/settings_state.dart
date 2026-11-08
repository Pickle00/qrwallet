import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:qrwallet/models/app_settings_model.dart';

part 'settings_state.freezed.dart';

/// One-shot message for the screen to show once, such as a snackbar.
enum SettingsNotice {
  backupSaved,
  backupRestored,
  nothingToRestore,
  dataDeleted,
}

@freezed
sealed class SettingsState with _$SettingsState {
  const factory SettingsState.initial() = SettingsInitial;
  const factory SettingsState.loading() = SettingsLoading;

  /// [notice] is set for a single emission, then cleared.
  const factory SettingsState.success({
    required AppSettingsModel settings,

    /// Entries that need biometrics before they are shown.
    required int protectedCount,

    /// True while a backup, restore or delete is running.
    required bool busy,
    SettingsNotice? notice,
  }) = SettingsSuccess;

  const factory SettingsState.error({required String error}) = SettingsError;
}
