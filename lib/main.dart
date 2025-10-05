import 'package:flutter/material.dart';

import 'screens/welcome.dart';
import 'screens/dashboard.dart';

void main() {
  runApp(const StockShieldApp());
}

class StockShieldApp extends StatelessWidget {
  const StockShieldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StockShield',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange, // gold/orange accent
          primary: const Color(0xFF0D1B2A), // deep blue
          secondary: Colors.orangeAccent,
        ),
        useMaterial3: true,
      ),
      // By default, show WelcomePage
      home: const WelcomePage(),
    );
  }
}
