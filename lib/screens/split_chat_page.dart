import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import '../services/firebase_service.dart';
import '../services/hybrid_service.dart';  
import '../widgets/chat_side.dart';

class SplitChatPage extends StatefulWidget {
  final String user1;
  final String avatar1;
  final String user2;
  final String avatar2;

  const SplitChatPage({
    super.key,
    required this.user1,
    required this.avatar1,
    required this.user2,
    required this.avatar2,
  });

  @override
  State<SplitChatPage> createState() => _SplitChatPageState();
}

class _SplitChatPageState extends State<SplitChatPage> {
  final FirebaseService firebaseService = FirebaseService();
  final controller1 = TextEditingController();
  final controller2 = TextEditingController();
  bool showDecrypted = true;

  @override
  void initState() {
    super.initState();
    // Protection anti-screenshot
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  String getRoomId() {
    List<String> users = [widget.user1, widget.user2];
    users.sort();
    return users.join("_");
  }

  void send(String fromUser, String text) async {
    if (text.trim().isEmpty) return;
    // ← MODIFIÉ : utiliser HybridService au lieu de SecureEncryptionService
    String encryptedText = HybridService.encrypt(text);
    await firebaseService.sendMessage(getRoomId(), fromUser, encryptedText);
  }

  String formatTime(Timestamp? timestamp) {
    if (timestamp == null) return "";
    DateTime date = timestamp.toDate();
    return DateFormat('HH:mm').format(date);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Discussion Sécurisée 🔒"),
        backgroundColor: Colors.purple,
        elevation: 0,
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: IconButton(
              icon: Icon(
                showDecrypted ? Icons.visibility : Icons.visibility_off,
                color: Colors.purple,
              ),
              onPressed: () => setState(() => showDecrypted = !showDecrypted),
              tooltip: showDecrypted ? "Masquer les messages" : "Afficher les messages",
            ),
          ),
        ],
      ),
      body: Row(
        children: [
          Expanded(
            child: ChatSide(
              currentUser: widget.user1,
              otherUser: widget.user2,
              avatar: widget.avatar1,
              controller: controller1,
              themeColor: Colors.purple,
              roomId: getRoomId(),
              showDecrypted: showDecrypted,
              onSend: send,
              getAvatar: (sender) => sender == widget.user1 ? widget.avatar1 : widget.avatar2,
            ),
          ),
          Container(
            width: 1,
            color: Colors.grey.shade300,
          ),
          Expanded(
            child: ChatSide(
              currentUser: widget.user2,
              otherUser: widget.user1,
              avatar: widget.avatar2,
              controller: controller2,
              themeColor: Colors.teal,
              roomId: getRoomId(),
              showDecrypted: showDecrypted,
              onSend: send,
              getAvatar: (sender) => sender == widget.user1 ? widget.avatar1 : widget.avatar2,
            ),
          ),
        ],
      ),
    );
  }
}