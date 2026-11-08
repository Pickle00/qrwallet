import 'package:qrwallet/core/database/app_database.dart';
import 'package:qrwallet/models/app_settings_model.dart';

extension AppSettingsRowMapper on AppSettingsRow {
  AppSettingsModel toModel() => AppSettingsModel(
    biometricLock: biometricLock,
    boostBrightness: boostBrightness,
    keepScreenOn: keepScreenOn,
  );
}
