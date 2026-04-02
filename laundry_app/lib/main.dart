import 'package:flutter/material.dart';
import 'login.dart';

void main() {
  runApp(const KyusaApp());
}

class KyusaApp extends StatelessWidget {
  const KyusaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}