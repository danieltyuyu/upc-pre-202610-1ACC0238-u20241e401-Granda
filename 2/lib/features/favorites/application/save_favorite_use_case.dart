import 'package:pet_shop/features/favorites/domain/favorite_repository.dart';
import 'package:pet_shop/features/products/domain/product.dart';

class SaveFavoriteUseCase {
  final FavoriteRepository _repository;

  const SaveFavoriteUseCase({required this._repository});

  Future<void> execute(Product product) async {
    return _repository.saveFavorite(product);
  }
}
