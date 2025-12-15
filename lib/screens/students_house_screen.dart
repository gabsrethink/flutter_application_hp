import 'package:flutter/material.dart';
import '../services/hp_api_service.dart';
import '../models/character.dart';

class StudentsHouseScreen extends StatefulWidget {
  const StudentsHouseScreen({super.key});

  @override
  State<StudentsHouseScreen> createState() => _StudentsHouseScreenState();
}

class _StudentsHouseScreenState extends State<StudentsHouseScreen> {
  final HpApiService _apiService = HpApiService();
  String? _selectedHouse;
  List<Character> _students = [];
  bool _isLoading = false;

  final List<String> _houses = [
    'Gryffindor',
    'Slytherin',
    'Hufflepuff',
    'Ravenclaw',
  ];

  void _fetchStudents() async {
    if (_selectedHouse == null) return;

    setState(() => _isLoading = true);
    final results = await _apiService.getStudentsByHouse(_selectedHouse!);
    setState(() {
      _students = results;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Estudantes por Casa')),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Escolha uma casa:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          Column(
            children: _houses.map((house) {
              return RadioListTile<String>(
                title: Text(house),
                value: house,
                groupValue: _selectedHouse,
                onChanged: (value) {
                  setState(() {
                    _selectedHouse = value;
                    _students = [];
                  });
                },
              );
            }).toList(),
          ),
          ElevatedButton(
            onPressed: _selectedHouse != null ? _fetchStudents : null,
            child: const Text('Listar Estudantes'),
          ),
          const Divider(),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: _students.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(_students[index].name),
                        subtitle: Text(_students[index].house),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
