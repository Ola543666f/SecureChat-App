import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_config.dart';
import 'screens/login_screen.dart';
import 'services/hybrid_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Charger les variables d'environnement
  await FirebaseConfig.loadEnv();
  
  // Initialiser Firebase
  await Firebase.initializeApp(
    options: FirebaseConfig.options,
  );
  
  // Initialiser les clés RSA
  await HybridService.init();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chat PKI 🔐 RSA+AES',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}