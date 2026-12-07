import 'package:pet_shop/features/cart/domain/cart_item.dart';
import 'package:pet_shop/features/cart/domain/cart_repository.dart';
import 'package:pet_shop/features/cart/infrastructure/cart_api.dart';

class CartRepositoryImpl implements CartRepository {
  final CartApi _api;

  const CartRepositoryImpl({required this._api});

  @override
  Future<List<CartItem>> getCart() async {
    final dtos = await _api.getCart();
    return dtos
        .map(
          (dto) => CartItem(
            productId: dto.productId,
            title: dto.title,
            price: dto.price,
            image: dto.image,
            category: dto.category,
            quantity: dto.quantity,
          ),
        )
        .toList();
  }

  @override
  Future<void> updateCartItem(int productId, int quantity) async {
    await _api.updateCartItem(productId, quantity);
  }
}
