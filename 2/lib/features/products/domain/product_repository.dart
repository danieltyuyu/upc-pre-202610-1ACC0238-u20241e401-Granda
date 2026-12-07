import 'package:pet_shop/features/products/domain/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
}
