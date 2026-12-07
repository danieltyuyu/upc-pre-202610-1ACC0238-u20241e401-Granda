import 'package:pet_shop/features/products/domain/product.dart';

abstract class FavoriteRepository {
  Future<List<Product>> getFavorites();
  Future<void> saveFavorite(Product product);
  Future<void> deleteFavorite(int productId);
}
