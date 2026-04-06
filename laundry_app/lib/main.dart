import 'package:laundry_app/screens/get_maid_screen.dart';
import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      /// App title
      title: 'Kyusa App',

      /// Theme (optional but nice)
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),

      /// Start screen
      home: GetMaidScreen(),
    );
  }
}