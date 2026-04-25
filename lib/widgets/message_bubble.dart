import 'dart:convert';
import 'package:flutter/material.dart';

class MessageBubble extends StatelessWidget {
  final bool isMe;
  final String senderName;
  final String messageText;
  final String time;
  final String avatar;
  final Color themeColor;

  const MessageBubble({
    super.key,
    required this.isMe,
    required this.senderName,
    required this.messageText,
    required this.time,
    required this.avatar,
    required this.themeColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('🔒 La copie des messages est désactivée'),
            duration: Duration(seconds: 1),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isMe) ...[
              CircleAvatar(
                radius: 16,
                backgroundImage: avatar.isNotEmpty
                    ? MemoryImage(base64Decode(avatar))
                    : null,
                child: avatar.isEmpty
                    ? Icon(Icons.person, size: 16, color: themeColor)
                    : null,
              ),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isMe ? themeColor : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: isMe
                      ? CrossAxisAlignment.end
                      : CrossAxisAlignment.start,
                  children: [
                    if (!isMe)
                      Text(
                        senderName,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: themeColor,
                        ),
                      ),
                    const SizedBox(height: 2),
                    SelectableText(
                      messageText,
                      style: TextStyle(
                        color: isMe ? Colors.white : Colors.black87,
                        fontSize: 14,
                      ),
                      enableInteractiveSelection: false,
                      toolbarOptions: const ToolbarOptions(
                        copy: false,
                        cut: false,
                        paste: false,
                        selectAll: false,
                      ),
                    ),
                    if (time.isNotEmpty)
                      Text(
                        time,
                        style: TextStyle(
                          fontSize: 9,
                          color: isMe ? Colors.white70 : Colors.grey.shade600,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            if (isMe) ...[
              const SizedBox(width: 8),
              CircleAvatar(
                radius: 16,
                backgroundImage: avatar.isNotEmpty
                    ? MemoryImage(base64Decode(avatar))
                    : null,
                child: avatar.isEmpty
                    ? Icon(Icons.person, size: 16, color: Colors.white)
                    : null,
              ),
            ],
          ],
        ),
      ),
    );
  }
}