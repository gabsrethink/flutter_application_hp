import 'package:flutter/material.dart';
import '../services/hp_api_service.dart';
import '../models/character.dart';

class CharacterIdScreen extends StatefulWidget {
  const CharacterIdScreen({super.key});

  @override
  State<CharacterIdScreen> createState() => _CharacterIdScreenState();
}

class _CharacterIdScreenState extends State<CharacterIdScreen> {
  final TextEditingController _controller = TextEditingController();
  final HpApiService _apiService = HpApiService();
  String _resultText = "Digite um ID para buscar.";
  bool _isLoading = false;

  void _search() async {
    setState(() => _isLoading = true);
    final id = _controller.text.trim();

    if (id.isEmpty) {
      setState(() {
        _resultText = "Por favor, insira um ID.";
        _isLoading = false;
      });
      return;
    }

    final character = await _apiService.getCharacterById(id);

    setState(() {
      _isLoading = false;
      if (character != null) {
        _resultText = "Nome: ${character.name}\nCasa: ${character.house}";
      } else {
        _resultText = "Personagem não encontrado.";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buscar por ID')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'ID do Personagem',
                border: OutlineInputBorder(),
                hintText: 'Ex: 9e3f7ce4-b9a7...',
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: _search, child: const Text('Buscar')),
            const SizedBox(height: 20),
            _isLoading
                ? const CircularProgressIndicator()
                : Container(
                    padding: const EdgeInsets.all(16),
                    color: Colors.grey[200],
                    width: double.infinity,
                    child: Text(
                      _resultText,
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
