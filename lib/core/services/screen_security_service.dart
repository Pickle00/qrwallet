import 'dart:developer' as developer;

import 'package:flutter/services.dart';

/// Blocks screenshots, screen recording and the recent-apps preview while
/// something sensitive is on screen. Two things can ask for that, and the
/// screen stays protected while either one does.
class ScreenSecurityService {
  static const MethodChannel _channel = MethodChannel(
    'com.callmepickle.qrwallet/security',
  );

  bool _appLockOn = false;
  int _protectedEntriesOpen = 0;

  /// Keep the whole app protected while the biometric lock is on.
  Future<void> setAppLockOn({required bool enabled}) {
    _appLockOn = enabled;
    return _apply();
  }

  /// A protected entry was opened. Pair every call with [releaseProtectedEntry].
  Future<void> holdForProtectedEntry() {
    _protectedEntriesOpen++;
    return _apply();
  }

  Future<void> releaseProtectedEntry() {
    if (_protectedEntriesOpen > 0) _protectedEntriesOpen--;
    return _apply();
  }

  // A comfort-level safeguard: if it fails the app still works, so the failure
  // is logged instead of thrown.
  Future<void> _apply() async {
    try {
      await _channel.invokeMethod<void>('setSecure', {
        'secure': _appLockOn || _protectedEntriesOpen > 0,
      });
    } on PlatformException catch (e, st) {
      _log(e, st);
    } on MissingPluginException catch (e, st) {
      _log(e, st);
    }
  }

  void _log(Object error, StackTrace stackTrace) {
    developer.log(
      'Could not change screenshot protection',
      name: 'qrwallet.security',
      error: error,
      stackTrace: stackTrace,
    );
  }
}
