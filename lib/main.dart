import 'package:flutter/material.dart';
import 'splash_page.dart';
import 'home_page.dart';
import 'add_murojaah_page.dart';
import 'detail_page.dart';

void main() {
  runApp(const MurajaahApp());
}

class MurajaahApp extends StatelessWidget {
  const MurajaahApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Murojaah Qur\'an',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const SplashPage(), // halaman pembuka dulu
    );
  }
}
