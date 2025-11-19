import 'package:http/http.dart' as http;
import 'dart:convert';

class PokemonService {
  static Future<Map<String, dynamic>> fetchPokemon(int id) async {
    final response = await http.get(Uri.parse('https://pokeapi.co/api/v2/pokemon/$id'));
    return json.decode(response.body);
  }
}
