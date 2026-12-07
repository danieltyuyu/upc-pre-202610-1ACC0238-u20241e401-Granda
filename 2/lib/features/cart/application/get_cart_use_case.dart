import 'package:pet_shop/features/cart/domain/cart_item.dart';
import 'package:pet_shop/features/cart/domain/cart_repository.dart';

class GetCartUseCase {
  final CartRepository _repository;

  const GetCartUseCase({required this._repository});

  Future<List<CartItem>> execute() async {
    return _repository.getCart();
  }
}
