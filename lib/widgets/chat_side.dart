import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firebase_service.dart';
import '../services/hybrid_service.dart';
import 'message_bubble.dart';

class ChatSide extends StatefulWidget {
  final String currentUser;
  final String otherUser;
  final String avatar;
  final TextEditingController controller;
  final Color themeColor;
  final String roomId;
  final bool showDecrypted;
  final Function(String, String) onSend;
  final String Function(String) getAvatar;

  const ChatSide({
    super.key,
    required this.currentUser,
    required this.otherUser,
    required this.avatar,
    required this.controller,
    required this.themeColor,
    required this.roomId,
    required this.showDecrypted,
    required this.onSend,
    required this.getAvatar,
  });

  @override
  State<ChatSide> createState() => _ChatSideState();
}

class _ChatSideState extends State<ChatSide> {
  final FirebaseService _firebaseService = FirebaseService();

  String _formatTime(Timestamp? timestamp) {
    if (timestamp == null) return '';
    final date = timestamp.toDate();
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [widget.themeColor.withOpacity(0.05), Colors.white],
        ),
      ),
      child: Column(
        children: [
          _buildHeader(),
          Expanded(child: _buildMessageList()),
          _buildInput(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: widget.themeColor.withOpacity(0.1),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundImage: widget.avatar.isNotEmpty
                ? MemoryImage(base64Decode(widget.avatar))
                : null,
            child: widget.avatar.isEmpty
                ? Icon(Icons.person, color: widget.themeColor)
                : null,
          ),
          const SizedBox(width: 12),
          Text(
            widget.currentUser,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: widget.themeColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageList() {
    return StreamBuilder<QuerySnapshot>(
      stream: _firebaseService.getMessages(widget.roomId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 50, color: Colors.red.shade300),
                const SizedBox(height: 10),
                Text(
                  'Erreur de chargement',
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ],
            ),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.chat_bubble_outline, size: 50, color: Colors.grey.shade400),
                const SizedBox(height: 10),
                Text(
                  'Aucun message',
                  style: TextStyle(color: Colors.grey.shade600),
                ),
                Text(
                  'Soyez le premier à envoyer un message !',
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                ),
              ],
            ),
          );
        }

        final docs = snapshot.data!.docs;

        return ListView.builder(
          controller: ScrollController(),
          padding: const EdgeInsets.all(12),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final data = docs[index].data() as Map<String, dynamic>;
            final isMe = data['sender'] == widget.currentUser;
            final senderName = data['sender'] ?? 'Inconnu';
            final encryptedText = data['text'] ?? '';

            String messageText;
            if (widget.showDecrypted) {
              try {
                messageText = HybridService.decrypt(encryptedText);
              } catch (e) {
                messageText = '❌ Erreur de décryptage';
              }
            } else {
              messageText = encryptedText.length > 30
                  ? '${encryptedText.substring(0, 30)}...'
                  : encryptedText;
            }

            final time = _formatTime(data['time']);
            final userAvatar = widget.getAvatar(senderName);

            return MessageBubble(
              isMe: isMe,
              senderName: senderName,
              messageText: messageText,
              time: time,
              avatar: userAvatar,
              themeColor: widget.themeColor,
            );
          },
        );
      },
    );
  }

  Widget _buildInput() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: widget.controller,
              decoration: InputDecoration(
                hintText: 'Message à ${widget.otherUser}...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.themeColor,
            ),
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white),
              onPressed: () {
                if (widget.controller.text.trim().isNotEmpty) {
                  widget.onSend(
                    widget.currentUser,
                    widget.controller.text,
                  );
                  widget.controller.clear();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}