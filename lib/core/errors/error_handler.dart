import 'dart:developer' as developer;

abstract final class ErrorHandler {
  /// Logs [error] and returns the user-facing [customMessage]. The message must
  /// be specific to the action that failed, never a generic fallback.
  static String formatError(Object error, {required String customMessage}) {
    developer.log(customMessage, name: 'qrwallet.error', error: error);
    return customMessage;
  }
}
