import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // هذا الاستيراد ضروري جداً
import 'screens/shop_provider.dart';   // تأكد من المسار
import 'screens/login_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ShopProvider()..fetchLaptops(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'متجرك للابتوبات',
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Arial'),
      home: LoginScreen(),
    );
  }
}