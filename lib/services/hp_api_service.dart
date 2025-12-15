import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character.dart';

class HpApiService {
  static const String _baseUrl = 'https://hp-api.onrender.com/api';

  Future<Character?> getCharacterById(String id) async {
    final url = Uri.parse('$_baseUrl/character/$id');
    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        if (data.isNotEmpty) {
          return Character.fromJson(data[0]);
        }
      }
    } catch (e) {
      print('Erro ao buscar personagem: $e');
    }
    return null;
  }

  Future<List<Character>> getStaff() async {
    final url = Uri.parse('$_baseUrl/characters/staff');
    return _fetchList(url);
  }

  Future<List<Character>> getStudentsByHouse(String house) async {
    final url = Uri.parse('$_baseUrl/characters/house/${house.toLowerCase()}');
    return _fetchList(url);
  }

  Future<List<Character>> _fetchList(Uri url) async {
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => Character.fromJson(json)).toList();
      }
    } catch (e) {
      print('Erro na requisição: $e');
    }
    return [];
  }
}
