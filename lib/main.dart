import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'screens/login_screen.dart'; // 1. Import Login Screen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Traffic App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // 2. ដូរពី HomeScreen() មកដាក់ LoginScreen() វិញ
      home: const LoginScreen(),
    );
  }
}