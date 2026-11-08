import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:qrwallet/models/app_theme_mode.dart';

part 'app_settings_model.freezed.dart';

/// Preferences from the Settings screen.
@freezed
abstract class AppSettingsModel with _$AppSettingsModel {
  const factory AppSettingsModel({
    /// Ask for biometrics before the app opens.
    required bool biometricLock,

    /// Raise the screen to full brightness while an entry is open.
    required bool boostBrightness,

    /// Keep the screen awake while an entry is open.
    required bool keepScreenOn,

    /// Light, dark, or follow the device.
    required AppThemeMode themeMode,
  }) = _AppSettingsModel;

  /// What a fresh install uses until the user changes something.
  static const AppSettingsModel defaults = AppSettingsModel(
    biometricLock: false,
    boostBrightness: true,
    keepScreenOn: true,
    themeMode: AppThemeMode.light,
  );
}
