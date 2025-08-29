import 'package:flutter/material.dart';
import 'package:vitapulse/welcome.dart';
import 'package:vitapulse/profile.dart';
import 'package:vitapulse/menu.dart';
import 'package:vitapulse/diagnose.dart';
import 'package:vitapulse/history.dart';
import 'package:vitapulse/emergency.dart';
import 'package:vitapulse/history_detail_page.dart';

// Global list to store diagnosis history
List<Map<String, String>> diagnosisHistory = [];

// Global map to store user profile data
Map<String, String> userProfile = {
  'name': 'สมศรี เจริญลาภ',
  'phone': '0972841893',
  'gender': 'หญิง',
  'age': '61',
  'email': 'somsri893@gmail.com',
  'imageUrl': 'https://placehold.co/150x150/E0E0EC/FFFFFF/png',
};

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VitaPulse',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/welcome',
      routes: {
        '/welcome': (context) => const WelcomePage(),
        '/menu': (context) => const MenuPage(),
        '/diagnose': (context) => const DiagnosePage(),
        '/emergency': (context) => const EmergencyPage(),
        '/history': (context) => const HistoryPage(),
        '/profile': (context) => const ProfilePage(),
        '/history_detail': (context) => const HistoryDetailPage(),
      },
    );
  }
}
