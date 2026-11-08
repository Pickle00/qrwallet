import 'package:flutter/services.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';
import 'package:share_plus/share_plus.dart';

class ShareService {
  Future<void> shareText(String text) async {
    try {
      await SharePlus.instance.share(ShareParams(text: text));
    } on PlatformException catch (e) {
      throw PlatformServiceException(e.message ?? 'Share failed');
    }
  }
}
