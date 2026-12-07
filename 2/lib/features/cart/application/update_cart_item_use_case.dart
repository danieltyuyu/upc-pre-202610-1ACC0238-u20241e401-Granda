import 'package:pet_shop/features/cart/domain/cart_repository.dart';

class UpdateCartItemUseCase {
  final CartRepository _repository;

  const UpdateCartItemUseCase({required this._repository});

  Future<void> execute(int productId, int quantity) async {
    return _repository.updateCartItem(productId, quantity);
  }
}
