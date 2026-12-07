import 'dart:convert';
import 'dart:io';

import 'package:book_verse_app/features/books/infrastructure/remote/book_dto.dart';
import 'package:http/http.dart' as http;

class BookApi {
  final String baseUrl = 'https://openlibrary.org/search.json';

  Future<List<BookDto>> searchBooks(String query) async {
    final uri = Uri.parse(baseUrl).replace(queryParameters: {'q': query});
    final response = await http.get(uri);

    if (response.statusCode == HttpStatus.ok) {
      final jsonResponse = jsonDecode(response.body) as Map<String, dynamic>;
      final docs = jsonResponse['docs'] as List<dynamic>? ?? [];
      return docs
          .map((item) => BookDto.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load books (status ${response.statusCode})');
    }
  }
}
