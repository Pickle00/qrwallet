import 'package:flutter/services.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';

class ClipboardService {
  Future<void> copy(String text) async {
    try {
      await Clipboard.setData(ClipboardData(text: text));
    } on PlatformException catch (e) {
      throw PlatformServiceException(e.message ?? 'Clipboard write failed');
    }
  }

  /// Plain text currently on the clipboard, or null when it holds none.
  Future<String?> readText() async {
    try {
      final data = await Clipboard.getData(Clipboard.kTextPlain);
      return data?.text;
    } on PlatformException catch (e) {
      throw PlatformServiceException(e.message ?? 'Clipboard read failed');
    }
  }
}
