import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';

/// Saves a backup to a file the user picks, and reads one back.
class BackupFileService {
  static const String _mimeType = 'application/json';
  static const String _extension = 'json';

  /// Writes [text] to a file the user names. Returns false when they close the
  /// save dialog without saving.
  Future<bool> save({required String fileName, required String text}) async {
    try {
      final saved = await FilePicker.saveFile(
        fileName: fileName,
        bytes: Uint8List.fromList(utf8.encode(text)),
        mimeType: _mimeType,
      );
      return saved != null;
    } on PlatformException catch (e) {
      throw PlatformServiceException(e.message ?? 'Could not save the file');
    }
  }

  /// Text of the file the user picks, or null when they close the picker.
  Future<String?> pickText() async {
    try {
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const [_extension],
      );
      if (file == null) return null;
      return utf8.decode(await file.readAsBytes());
    } on PlatformException catch (e) {
      throw PlatformServiceException(e.message ?? 'Could not open the file');
    } on FormatException catch (e) {
      throw BackupFormatException(e.message);
    }
  }
}
