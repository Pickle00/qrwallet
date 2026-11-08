import 'dart:developer' as developer;

import 'package:screen_brightness/screen_brightness.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

/// Makes a displayed QR easy to scan: full brightness and screen kept awake,
/// both undone on [restore].
class ScreenDisplayService {
  static const double _maxBrightness = 1;

  Future<void> boost({
    required bool maxBrightness,
    required bool keepAwake,
  }) async {
    if (maxBrightness) {
      await _run(
        () => ScreenBrightness.instance.setApplicationScreenBrightness(
          _maxBrightness,
        ),
      );
    }
    if (keepAwake) await _run(WakelockPlus.enable);
  }

  Future<void> restore() async {
    await _run(ScreenBrightness.instance.resetApplicationScreenBrightness);
    await _run(WakelockPlus.disable);
  }

  // Brightness and wakelock are comfort features: a failure must not block
  // showing the QR, so it is logged instead of thrown.
  Future<void> _run(Future<void> Function() action) async {
    try {
      await action();
    } on Object catch (e, st) {
      developer.log(
        'Screen display service call failed',
        name: 'qrwallet.display',
        error: e,
        stackTrace: st,
      );
    }
  }
}
