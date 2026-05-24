import 'package:flutter/material.dart';

import 'pages/dashboard_page.dart';

void main() {
  runApp(const AwbpcApp());
}

class AwbpcApp extends StatelessWidget {
  const AwbpcApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AWBPC',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F1B3D)),
        scaffoldBackgroundColor: const Color(0xFFF3F4F6),
      ),
      home: const DashboardPage(),
    );
  }
}
