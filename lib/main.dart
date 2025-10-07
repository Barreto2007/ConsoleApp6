import 'package:flutter/material.dart';
import 'package:fitmanager_pro/screens/login_screen.dart';

void main() {
  runApp(const FitManagerApp());
}

class FitManagerApp extends StatelessWidget {
  const FitManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FitManager Pro',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const LoginPage(),
    );
  }
}