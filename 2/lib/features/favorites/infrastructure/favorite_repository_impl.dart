import 'package:pet_shop/features/favorites/domain/favorite_repository.dart';
import 'package:pet_shop/features/favorites/infrastructure/favorite_dao.dart';
import 'package:pet_shop/features/favorites/infrastructure/favorite_entity.dart';
import 'package:pet_shop/features/products/domain/product.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteDao _dao;

  const FavoriteRepositoryImpl({required this._dao});

  @override
  Future<List<Product>> getFavorites() async {
    final entities = await _dao.getAllFavorites();
    return entities
        .map(
          (entity) => Product(
            id: entity.id,
            title: entity.title,
            price: entity.price,
            description: entity.description,
            image: entity.image,
            category: entity.category,
            rating: entity.rating,
            stock: entity.stock,
          ),
        )
        .toList();
  }

  @override
  Future<void> saveFavorite(Product product) async {
    await _dao.insertFavorite(
      FavoriteEntity(
        id: product.id,
        title: product.title,
        price: product.price,
        description: product.description,
        image: product.image,
        category: product.category,
        rating: product.rating,
        stock: product.stock,
      ),
    );
  }

  @override
  Future<void> deleteFavorite(int productId) async {
    await _dao.deleteFavorite(productId);
  }
}
