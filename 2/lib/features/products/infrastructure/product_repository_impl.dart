import 'package:pet_shop/features/products/domain/product.dart';
import 'package:pet_shop/features/products/domain/product_repository.dart';
import 'package:pet_shop/features/products/infrastructure/product_api.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductApi _api;

  const ProductRepositoryImpl({required this._api});

  @override
  Future<List<Product>> getProducts() async {
    final dtos = await _api.getProducts();
    return dtos
        .map(
          (dto) => Product(
            id: dto.id,
            title: dto.title,
            price: dto.price,
            description: dto.description,
            image: dto.image,
            category: dto.category,
            rating: dto.rating,
            stock: dto.stock,
          ),
        )
        .toList();
  }
}
