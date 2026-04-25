import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../services/firebase_service.dart';
import '../services/hybrid_service.dart';
import '../widgets/user_card.dart';
import 'chat_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final FirebaseService _firebaseService = FirebaseService();
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  String _avatar1 = '';
  String _avatar2 = '';

  Future<String> _pickImage() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: true,
    );
    if (result != null && result.files.single.bytes != null) {
      return base64Encode(result.files.single.bytes!);
    }
    return '';
  }

  void _pickImageForUser(int userNumber) async {
    final image = await _pickImage();
    setState(() {
      if (userNumber == 1) {
        _avatar1 = image;
      } else {
        _avatar2 = image;
      }
    });
  }

  void _startChat() {
    if (_controller1.text.trim().isEmpty || _controller2.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez entrer les deux noms d\'utilisateur'),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatScreen(
          user1: _controller1.text.trim(),
          avatar1: _avatar1,
          user2: _controller2.text.trim(),
          avatar2: _avatar2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: const [
              Color.fromARGB(255, 120, 73, 128),
              Color.fromARGB(255, 247, 175, 185),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 30),
              const Text(
                'Chat PKI 🔐',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: UserCard(
                        title: 'Utilisateur 1',
                        controller: _controller1,
                        avatar: _avatar1,
                        color: Colors.purple,
                        onPickImage: () => _pickImageForUser(1),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: UserCard(
                        title: 'Utilisateur 2',
                        controller: _controller2,
                        avatar: _avatar2,
                        color: Colors.teal,
                        onPickImage: () => _pickImageForUser(2),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: ElevatedButton(
                  onPressed: _startChat,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Commencer la discussion 🔐',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}