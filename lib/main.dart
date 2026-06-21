import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyA_bj5Zbc9U1al0b8SeHlMMVI_B02uFWDA",
      authDomain: "daffapab.firebaseapp.com",
      projectId: "daffapab",
      storageBucket: "daffapab.firebasestorage.app",
      messagingSenderId: "522424378326",
      appId: "1:522424378326:android:7bdc81fac2e7f859ff7a77",
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpaceNews Core',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0B0C2A)),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}