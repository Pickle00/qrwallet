import 'dart:async';

import 'package:qrwallet/core/database/daos/settings_dao.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';
import 'package:qrwallet/models/app_settings_model.dart';
import 'package:qrwallet/models/app_theme_mode.dart';
import 'package:qrwallet/repositories/settings_repo/settings_mappers.dart';

class SettingsRepo {
  SettingsRepo({required SettingsDao dao}) : _dao = dao;

  final SettingsDao _dao;

  Stream<AppSettingsModel> watchSettings() {
    return _dao
        .watch()
        .map((row) => row?.toModel() ?? AppSettingsModel.defaults)
        .transform(
          StreamTransformer<AppSettingsModel, AppSettingsModel>.fromHandlers(
            handleError: (error, stackTrace, sink) {
              sink.addError(StorageException(error.toString()), stackTrace);
            },
          ),
        );
  }

  Future<AppSettingsModel> readSettings() async {
    final row = await _guard(_dao.read);
    return row?.toModel() ?? AppSettingsModel.defaults;
  }

  Future<void> setBiometricLock({required bool enabled}) =>
      _guard(() => _dao.setBiometricLock(enabled));

  Future<void> setBoostBrightness({required bool enabled}) =>
      _guard(() => _dao.setBoostBrightness(enabled));

  Future<void> setKeepScreenOn({required bool enabled}) =>
      _guard(() => _dao.setKeepScreenOn(enabled));

  Future<void> setThemeMode(AppThemeMode mode) =>
      _guard(() => _dao.setThemeMode(mode.name));

  /// Puts every preference back to its default.
  Future<void> reset() => _guard(_dao.clear);

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on Object catch (e) {
      throw StorageException(e.toString());
    }
  }
}
