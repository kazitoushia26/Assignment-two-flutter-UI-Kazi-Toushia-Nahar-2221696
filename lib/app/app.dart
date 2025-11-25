import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/reports_screen.dart';
import '../screens/cards_screen.dart';
import '../screens/profile_screen.dart';
import '../widgets/bottom_navbar.dart';

class StudentBankingApp extends StatelessWidget {
  const StudentBankingApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Banking',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const MainApp(),
    );
  }
}

class MainApp extends StatefulWidget {
  const MainApp({Key? key}) : super(key: key);

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const ReportsScreen(),
    const CardsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavbar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
