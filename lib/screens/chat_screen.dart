import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/firebase_service.dart';
import '../services/hybrid_service.dart';
import '../widgets/chat_side.dart';

class ChatScreen extends StatefulWidget {
  final String user1;
  final String avatar1;
  final String user2;
  final String avatar2;

  const ChatScreen({
    super.key,
    required this.user1,
    required this.avatar1,
    required this.user2,
    required this.avatar2,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final FirebaseService _firebaseService = FirebaseService();
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  bool _showDecrypted = true;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  String get _roomId {
    List<String> users = [widget.user1, widget.user2];
    users.sort();
    return users.join('_');
  }

  void _sendMessage(String fromUser, String text) async {
    if (text.trim().isEmpty) return;
    final encryptedText = HybridService.encrypt(text);
    await _firebaseService.sendMessage(_roomId, fromUser, encryptedText);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat PKI 🔐'),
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
                _showDecrypted ? Icons.visibility : Icons.visibility_off,
                color: Colors.purple,
              ),
              onPressed: () => setState(() {
                _showDecrypted = !_showDecrypted;
              }),
              tooltip: _showDecrypted ? 'Masquer les messages' : 'Afficher les messages',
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
              controller: _controller1,
              themeColor: Colors.purple,
              roomId: _roomId,
              showDecrypted: _showDecrypted,
              onSend: _sendMessage,
              getAvatar: (sender) => sender == widget.user1
                  ? widget.avatar1
                  : widget.avatar2,
            ),
          ),
          Container(width: 1, color: Colors.grey.shade300),
          Expanded(
            child: ChatSide(
              currentUser: widget.user2,
              otherUser: widget.user1,
              avatar: widget.avatar2,
              controller: _controller2,
              themeColor: Colors.teal,
              roomId: _roomId,
              showDecrypted: _showDecrypted,
              onSend: _sendMessage,
              getAvatar: (sender) => sender == widget.user1
                  ? widget.avatar1
                  : widget.avatar2,
            ),
          ),
        ],
      ),
    );
  }
}