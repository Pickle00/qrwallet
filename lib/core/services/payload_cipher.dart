import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:qrwallet/core/errors/app_exceptions.dart';

/// Encrypts the content of saved entries (QR text, links, account details)
/// before it is written to the database.
///
/// AES-256-GCM with a random key that never leaves secure storage, which keeps
/// it wrapped by a hardware-backed Android Keystore key. Call [init] once at
/// startup, before the first [encrypt] or [decrypt].
class PayloadCipher {
  PayloadCipher({FlutterSecureStorage? storage})
    : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;
  final AesGcm _algorithm = AesGcm.with256bits();
  SecretKey? _key;

  static const String _keyName = 'payload_key_v1';

  /// Marks an encrypted value, so rows saved before encryption existed can be
  /// told apart and upgraded.
  static const String _prefix = 'enc1:';

  /// Loads the key, creating it the first time the app runs.
  Future<void> init() async {
    try {
      final stored = await _storage.read(key: _keyName);
      if (stored != null) {
        _key = SecretKey(base64Decode(stored));
        return;
      }
      final created = await _algorithm.newSecretKey();
      await _storage.write(
        key: _keyName,
        value: base64Encode(await created.extractBytes()),
      );
      _key = created;
    } on Object catch (e) {
      throw PayloadCryptoException('Could not load the encryption key: $e');
    }
  }

  bool isEncrypted(String value) => value.startsWith(_prefix);

  Future<String> encrypt(String plainText) async {
    final key = _requireKey();
    try {
      final box = await _algorithm.encrypt(
        utf8.encode(plainText),
        secretKey: key,
      );
      return '$_prefix${base64Encode(box.concatenation())}';
    } on Object catch (e) {
      throw PayloadCryptoException('Could not encrypt: $e');
    }
  }

  /// Returns [value] decrypted. A value without the encryption marker is an
  /// old plain-text row and comes back unchanged.
  Future<String> decrypt(String value) async {
    if (!isEncrypted(value)) return value;
    final key = _requireKey();
    try {
      final box = SecretBox.fromConcatenation(
        base64Decode(value.substring(_prefix.length)),
        nonceLength: _algorithm.nonceLength,
        macLength: _algorithm.macAlgorithm.macLength,
      );
      return utf8.decode(await _algorithm.decrypt(box, secretKey: key));
    } on Object catch (e) {
      throw PayloadCryptoException('Could not decrypt: $e');
    }
  }

  SecretKey _requireKey() {
    final key = _key;
    if (key == null) {
      throw const PayloadCryptoException('The encryption key is not loaded');
    }
    return key;
  }
}
