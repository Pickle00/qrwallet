import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';

/// Asks the device to confirm the user with biometrics or the screen lock.
class BiometricService {
  BiometricService({LocalAuthentication? auth})
    : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  /// False when the device has no biometrics or screen lock set up.
  Future<bool> isAvailable() async {
    try {
      return await _auth.isDeviceSupported();
    } on PlatformException catch (e) {
      throw PlatformServiceException(e.message ?? 'Biometrics unavailable');
    }
  }

  /// True when the user passed the check, false when they cancelled or failed.
  Future<bool> authenticate({required String reason}) async {
    try {
      return await _auth.authenticate(localizedReason: reason);
    } on LocalAuthException catch (e) {
      if (e.code == LocalAuthExceptionCode.userCanceled ||
          e.code == LocalAuthExceptionCode.systemCanceled ||
          e.code == LocalAuthExceptionCode.timeout) {
        return false;
      }
      throw PlatformServiceException(e.description ?? e.code.name);
    } on PlatformException catch (e) {
      throw PlatformServiceException(e.message ?? 'Biometrics unavailable');
    }
  }
}
