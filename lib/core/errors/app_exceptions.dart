/// Local database read or write failed.
class StorageException implements Exception {
  const StorageException(this.message);

  final String message;

  @override
  String toString() => 'StorageException: $message';
}

/// The requested entry no longer exists.
class NotFoundException implements Exception {
  const NotFoundException(this.resource);

  final String resource;

  @override
  String toString() => 'NotFoundException: $resource';
}

/// No readable QR code could be found in an image.
class QrDecodeException implements Exception {
  const QrDecodeException(this.message);

  final String message;

  @override
  String toString() => 'QrDecodeException: $message';
}

/// A device capability (clipboard, share sheet) failed.
class PlatformServiceException implements Exception {
  const PlatformServiceException(this.message);

  final String message;

  @override
  String toString() => 'PlatformServiceException: $message';
}

/// A backup file is not valid JSON or is not a QR Wallet backup.
class BackupFormatException implements Exception {
  const BackupFormatException(this.message);

  final String message;

  @override
  String toString() => 'BackupFormatException: $message';
}

/// Saved content could not be encrypted or decrypted.
class PayloadCryptoException implements Exception {
  const PayloadCryptoException(this.message);

  final String message;

  @override
  String toString() => 'PayloadCryptoException: $message';
}
