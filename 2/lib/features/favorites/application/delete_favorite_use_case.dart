import 'package:pet_shop/features/favorites/domain/favorite_repository.dart';

class DeleteFavoriteUseCase {
  final FavoriteRepository _repository;

  const DeleteFavoriteUseCase({required this._repository});

  Future<void> execute(int productId) async {
    return _repository.deleteFavorite(productId);
  }
}
