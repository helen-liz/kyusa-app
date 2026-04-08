import 'package:flutter/material.dart';
import 'screens/sweeping_and_mopping_screen.dart';
// import 'screens/get_maid_screen.dart'; // optional if you want to switch later

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Kyusa App',

      theme: ThemeData(
        primaryColor: const Color(0xFF1565C0),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
        ),
      ),

      // 🔥 THIS IS THE IMPORTANT CHANGE
      home: const SweepingMoppingScreen(),
      // home: const GetMaidScreen(), // switch anytime for testing
    );
  }
}