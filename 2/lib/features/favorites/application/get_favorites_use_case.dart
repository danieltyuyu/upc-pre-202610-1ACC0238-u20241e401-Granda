import 'package:pet_shop/features/favorites/domain/favorite_repository.dart';
import 'package:pet_shop/features/products/domain/product.dart';

class GetFavoritesUseCase {
  final FavoriteRepository _repository;

  const GetFavoritesUseCase({required this._repository});

  Future<List<Product>> execute() async {
    return _repository.getFavorites();
  }
}
