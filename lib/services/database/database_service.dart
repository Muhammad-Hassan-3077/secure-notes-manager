
import 'package:hive_flutter/hive_flutter.dart';

import '../security/encryption_service.dart';

class DatabaseService {
  static const String boxName = 'secure_notes';

  static Future<Box<dynamic>> initialize() async {
    // Initialize Hive
    await Hive.initFlutter();

    // Get the encryption key from secure storage
    final encryptionKey =
    await EncryptionService().getEncryptionKey();

    // Open encrypted Hive database
    final box = await Hive.openBox<dynamic>(
      boxName,
      encryptionCipher: HiveAesCipher(encryptionKey),
    );

    return box;
  }

  // Close database
  static Future<void> close() async {
    await Hive.close();
  }
}
