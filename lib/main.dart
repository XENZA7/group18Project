import 'package:flutter/material.dart';
import 'login_page.dart';

/// SISCompanionApp
/// Main entry point for the application.
/// Sets up the MaterialApp, theme, and initial route.
class SISCompanionApp extends StatelessWidget {
  const SISCompanionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIS Companion',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 21, 236, 236),
          foregroundColor: Color.fromARGB(255, 218, 4, 4),
          elevation: 4.0,
        ),
      ),
      home: const LoginPage(),
    );
  }
}

void main() {
  runApp(const SISCompanionApp());
}