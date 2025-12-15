import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hogwarts Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/character_by_id'),
              child: const Text('Listar Personagem por ID'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/staff_list'),
              child: const Text('Listar Professores'),
            ),
            ElevatedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/students_by_house'),
              child: const Text('Listar Estudantes por Casa'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
              ),
              onPressed: () {
                SystemNavigator.pop();
              },
              child: const Text('Sair', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
