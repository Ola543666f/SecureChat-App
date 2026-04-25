import 'dart:convert';
import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  final String title;
  final TextEditingController controller;
  final String avatar;
  final Color color;
  final VoidCallback onPickImage;

  const UserCard({
    super.key,
    required this.title,
    required this.controller,
    required this.avatar,
    required this.color,
    required this.onPickImage,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color.withOpacity(0.1), Colors.white],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: onPickImage,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: color, width: 3),
                ),
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: avatar.isNotEmpty
                      ? MemoryImage(base64Decode(avatar))
                      : null,
                  child: avatar.isEmpty
                      ? Icon(Icons.camera_alt, size: 40, color: color)
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Nom d'utilisateur",
                prefixIcon: Icon(Icons.person, color: color),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: color, width: 2),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}