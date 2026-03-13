import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const GodLifeApp());
}

class GodLifeApp extends StatelessWidget {
  const GodLifeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '갓생살기',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF12AFCB),
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
