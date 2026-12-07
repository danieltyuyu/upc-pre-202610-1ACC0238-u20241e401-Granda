import 'package:pet_shop/features/cart/domain/cart_item.dart';

abstract class CartRepository {
  Future<List<CartItem>> getCart();
  Future<void> updateCartItem(int productId, int quantity);
}
