import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'package:pointycastle/export.dart';

class RSAService {
  // Générer une paire de clés RSA 2048 bits
  static AsymmetricKeyPair<RSAPublicKey, RSAPrivateKey> generateKeyPair() {
    final secureRandom = SecureRandom('Fortuna')
      ..seed(KeyParameter(Uint8List.fromList(
        List.generate(32, (_) => Random.secure().nextInt(256))
      )));
    
    final keyGen = RSAKeyGenerator()
      ..init(ParametersWithRandom(
        RSAKeyGeneratorParameters(BigInt.parse('65537'), 2048, 64),
        secureRandom,
      ));
    
    final pair = keyGen.generateKeyPair();
    return AsymmetricKeyPair<RSAPublicKey, RSAPrivateKey>(
      pair.publicKey as RSAPublicKey,
      pair.privateKey as RSAPrivateKey,
    );
  }

  // Chiffrer avec clé publique RSA
  static String encryptWithPublicKey(String text, RSAPublicKey publicKey) {
    final cipher = PKCS1Encoding(RSAEngine())
      ..init(true, PublicKeyParameter<RSAPublicKey>(publicKey));
    final encrypted = cipher.process(utf8.encode(text) as Uint8List);
    return base64Encode(encrypted);
  }

  // Déchiffrer avec clé privée RSA
  static String decryptWithPrivateKey(String encryptedText, RSAPrivateKey privateKey) {
    final cipher = PKCS1Encoding(RSAEngine())
      ..init(false, PrivateKeyParameter<RSAPrivateKey>(privateKey));
    final decrypted = cipher.process(base64Decode(encryptedText));
    return utf8.decode(decrypted);
  }

  // Convertir clé publique en base64
  static String publicKeyToBase64(RSAPublicKey publicKey) {
    final modulus = publicKey.modulus!.toString();
    final exponent = publicKey.exponent!.toString();
    final data = '$modulus:$exponent';
    return base64Encode(utf8.encode(data));
  }

  // Restaurer clé publique depuis base64
  static RSAPublicKey publicKeyFromBase64(String base64Key) {
    final decoded = utf8.decode(base64Decode(base64Key));
    final parts = decoded.split(':');
    return RSAPublicKey(BigInt.parse(parts[0]), BigInt.parse(parts[1]));
  }

  // Convertir clé privée en base64 (version simplifiée)
  static String privateKeyToBase64(RSAPrivateKey privateKey) {
    final modulus = privateKey.modulus!.toString();
    final privateExponent = privateKey.privateExponent!.toString();
    final p = privateKey.p!.toString();
    final q = privateKey.q!.toString();
    final data = '$modulus:$privateExponent:$p:$q';
    return base64Encode(utf8.encode(data));
  }

  // Restaurer clé privée depuis base64
  static RSAPrivateKey privateKeyFromBase64(String base64Key) {
    final decoded = utf8.decode(base64Decode(base64Key));
    final parts = decoded.split(':');
    return RSAPrivateKey(
      BigInt.parse(parts[0]),
      BigInt.parse(parts[1]),
      BigInt.parse(parts[2]),
      BigInt.parse(parts[3]),
    );
  }
}