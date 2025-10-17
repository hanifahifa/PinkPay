import 'package:flutter/material.dart';
import 'pages/dashboard_pages.dart';

void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CampusWallet',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF007AFF)),
        useMaterial3: true,
        fontFamily: 'SF Pro Display',
      ),
      home: const DashboardPage(), // 👈 ini halaman pertama yang ditampilkan
    );
  }
}
