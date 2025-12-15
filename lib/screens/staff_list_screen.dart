import 'package:flutter/material.dart';
import '../services/hp_api_service.dart';
import '../models/character.dart';

class StaffListScreen extends StatefulWidget {
  const StaffListScreen({super.key});

  @override
  State<StaffListScreen> createState() => _StaffListScreenState();
}

class _StaffListScreenState extends State<StaffListScreen> {
  final HpApiService _apiService = HpApiService();
  late Future<List<Character>> _staffList;

  @override
  void initState() {
    super.initState();
    _staffList = _apiService.getStaff();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Professores de Hogwarts')),
      body: FutureBuilder<List<Character>>(
        future: _staffList,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erro: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Nenhum professor encontrado.'));
          }
          final staff = snapshot.data!;

          return ListView.builder(
            itemCount: staff.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(staff[index].name),
                leading: const Icon(Icons.person),
              );
            },
          );
        },
      ),
    );
  }
}
