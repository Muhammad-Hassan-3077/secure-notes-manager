
import 'dart:convert';
import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class EncryptionService {
  static const String _encryptionKeyName = 'secure_notes_encryption_key';

  final FlutterSecureStorage _secureStorage;

  EncryptionService({
    FlutterSecureStorage? secureStorage,
  }) : _secureStorage =
      secureStorage ?? const FlutterSecureStorage();

  /// Retrieves the existing AES-256 key or generates a new one.
  Future<List<int>> getEncryptionKey() async {
    final String? storedKey = await _secureStorage.read(
      key: _encryptionKeyName,
    );

    // Reuse the existing encryption key.
    if (storedKey != null) {
      final List<int> key = base64Url.decode(storedKey);

      if (key.length != 32) {
        throw StateError(
          'Invalid encryption key. Expected 32 bytes.',
        );
      }

      return key;
    }

    // Generate a cryptographically secure 256-bit key.
    final Random secureRandom = Random.secure();

    final List<int> newKey = List<int>.generate(
      32,
          (_) => secureRandom.nextInt(256),
    );

    // Store the key securely on the device.
    await _secureStorage.write(
      key: _encryptionKeyName,
      value: base64UrlEncode(newKey),
    );

    return newKey;
  }
}
