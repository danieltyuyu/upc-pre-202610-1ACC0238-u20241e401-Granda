import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:pet_shop/features/products/infrastructure/product_dto.dart';

class ProductApi {
  final String baseUrl =
      'https://petapi-591531460223.us-central1.run.app/api/products';

  Future<List<ProductDto>> getProducts() async {
    final uri = Uri.parse(baseUrl);
    final response = await http.get(uri);

    if (response.statusCode == HttpStatus.ok) {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final results = decoded['results'] as List<dynamic>? ?? [];
      return results
          .map((item) => ProductDto.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load products (status ${response.statusCode})');
    }
  }
}
