import 'package:pet_shop/features/products/domain/product.dart';
import 'package:pet_shop/features/products/domain/product_repository.dart';

class GetProductsUseCase {
  final ProductRepository _repository;

  const GetProductsUseCase({required this._repository});

  Future<List<Product>> execute() async {
    return _repository.getProducts();
  }
}
