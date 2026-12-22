import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const CoffeeShopPalembangApp());
}

class CoffeeShopPalembangApp extends StatelessWidget {
  const CoffeeShopPalembangApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coffee Shop Palembang',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4E342E)),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
