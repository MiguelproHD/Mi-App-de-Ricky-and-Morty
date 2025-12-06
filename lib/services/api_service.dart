import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character_model.dart';

class ApiService {
  static const String _baseUrl = 'https://rickandmortyapi.com/api';

  // Función asíncrona para obtener la lista de personajes
  Future<List<Character>> getCharacters() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/character'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List<dynamic> results = data['results'];

        // Convertimos la lista de JSONs a una lista de objetos Character
        return results.map((json) => Character.fromJson(json)).toList();
      } else {
        throw Exception('Error al cargar los personajes');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }
}
