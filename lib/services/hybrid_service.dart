import 'dart:convert';
import 'package:encrypt/encrypt.dart';

class HybridService {
  static final Key _aesKey = Key.fromUtf8('12345678901234567890123456789012');
  static final IV _iv = IV.fromLength(16);
  static final Encrypter _encrypter = Encrypter(AES(_aesKey));

  static Future<void> init({String? userName}) async {
    print('🔐 HybridService initialisé pour $userName');
  }

  static String encrypt(String text) {
    try {
      final encrypted = _encrypter.encrypt(text, iv: _iv);
      return encrypted.base64;
    } catch (e) {
      print('Erreur cryptage: $e');
      return text;
    }
  }

  static String decrypt(String encryptedText) {
    try {
      final decrypted = _encrypter.decrypt(
        Encrypted.fromBase64(encryptedText),
        iv: _iv,
      );
      return decrypted;
    } catch (e) {
      print('Erreur décryptage: $e');
      return '🔒 Message crypté';
    }
  }

  static String getPublicKey() {
    return 'temp_public_key';
  }

  static void setCurrentUser(String userName) {}
  
  static String encryptHybrid(String message, String recipientPublicKey) {
    return encrypt(message);
  }
  
  static String decryptHybrid(String encryptedPackage) {
    return decrypt(encryptedPackage);
  }
}