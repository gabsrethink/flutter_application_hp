import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';
import 'screens/character_id_screen.dart';
import 'screens/staff_list_screen.dart';
import 'screens/students_house_screen.dart';

void main() {
  runApp(const HogwartsApp());
}

class HogwartsApp extends StatelessWidget {
  const HogwartsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hogwarts API Client',
      theme: ThemeData(primarySwatch: Colors.deepPurple, useMaterial3: true),
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardScreen(),
        '/character_by_id': (context) => const CharacterIdScreen(),
        '/staff_list': (context) => const StaffListScreen(),
        '/students_by_house': (context) => const StudentsHouseScreen(),
      },
    );
  }
}
