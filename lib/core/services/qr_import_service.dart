import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';

/// Picks an image from the gallery and reads the QR code inside it.
class QrImportService {
  QrImportService({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  /// Decoded text of the first QR in the chosen image, or null when the user
  /// closes the picker without choosing one.
  Future<String?> pickAndDecode() async {
    final XFile? file;
    try {
      file = await _picker.pickImage(source: ImageSource.gallery);
    } on PlatformException catch (e) {
      throw PlatformServiceException(e.message ?? 'Could not open the gallery');
    }
    if (file == null) return null;

    final controller = MobileScannerController(autoStart: false);
    try {
      final capture = await controller.analyzeImage(
        file.path,
        formats: const [BarcodeFormat.qrCode],
      );
      final raw = capture?.barcodes
          .map((barcode) => barcode.rawValue)
          .whereType<String>()
          .where((value) => value.isNotEmpty)
          .firstOrNull;
      if (raw == null) {
        throw const QrDecodeException('No QR code found in the image');
      }
      return raw;
    } on PlatformException catch (e) {
      throw QrDecodeException(e.message ?? 'Could not read the image');
    } finally {
      await controller.dispose();
    }
  }
}
