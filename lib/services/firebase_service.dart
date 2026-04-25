import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Récupérer les messages d'une room
  Stream<QuerySnapshot> getMessages(String roomId) {
    return _db
        .collection('messages')
        .where('room', isEqualTo: roomId)
        .snapshots();
  }

  // Envoyer un message
  Future<void> sendMessage(
    String roomId,
    String sender,
    String encryptedText, {
    String? encryptedAESKey,
    String? iv,
  }) async {
    final data = {
      'room': roomId,
      'sender': sender,
      'text': encryptedText,
      'time': FieldValue.serverTimestamp(),
    };
    
    if (encryptedAESKey != null) data['encryptedAESKey'] = encryptedAESKey;
    if (iv != null) data['iv'] = iv;
    
    await _db.collection('messages').add(data);
  }

  // Sauvegarder la clé publique d'un utilisateur
  Future<void> savePublicKey(String userName, String publicKey) async {
    await _db.collection('publicKeys').doc(userName).set({
      'publicKey': publicKey,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // Récupérer la clé publique d'un utilisateur
  Future<String?> getPublicKey(String userName) async {
    final doc = await _db.collection('publicKeys').doc(userName).get();
    if (doc.exists) {
      final data = doc.data();
      if (data != null && data.containsKey('publicKey')) {
        return data['publicKey'] as String?;
      }
    }
    return null;
  }
}