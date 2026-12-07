import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:pet_shop/core/session/auth_session.dart';
import 'package:pet_shop/features/cart/infrastructure/cart_item_dto.dart';

class CartApi {
  final String baseUrl =
      'https://petapi-591531460223.us-central1.run.app/api/cart';
  final AuthSession _session;

  const CartApi({required this._session});

  Map<String, String> _headers() {
    final token = _session.token;
    return {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }

  Future<List<CartItemDto>> getCart() async {
    final uri = Uri.parse(baseUrl);
    final response = await http.get(uri, headers: _headers());

    if (response.statusCode == HttpStatus.ok) {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final results = decoded['results'] as List<dynamic>? ?? [];
      return results
          .map((item) => CartItemDto.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load cart (status ${response.statusCode})');
    }
  }

  Future<void> updateCartItem(int productId, int quantity) async {
    final uri = Uri.parse(baseUrl);
    final response = await http.post(
      uri,
      headers: _headers(),
      body: jsonEncode({'productId': productId, 'quantity': quantity}),
    );

    if (response.statusCode != HttpStatus.ok &&
        response.statusCode != HttpStatus.created) {
      throw Exception('Failed to update cart (status ${response.statusCode})');
    }
  }
}
