import 'dart:convert';
import 'dart:io';

import 'package:superhero/features/home/infrastructure/remote/hero_dto.dart';
import 'package:http/http.dart' as http;

class HeroApi {
  final String baseUrl =
      'https://www.superheroapi.com/api.php/f274286a22873ec9fc7a5782940f7ca2/search';

  Future<List<HeroDto>> searchHeroes(String query) async {
    final Uri url = Uri.parse('$baseUrl/$query');
    final http.Response response = await http.get(url);

    if (response.statusCode == HttpStatus.ok) {
      final jsonResponse = jsonDecode(response.body);
      final List results = jsonResponse['results'];
      return results.map((json) => HeroDto.fromJson(json)).toList();
    }
    throw Exception('Failed to load heroes');
  }
}
