import 'package:flutter/material.dart';
import 'package:pet_shop/features/favorites/application/delete_favorite_use_case.dart';
import 'package:pet_shop/features/favorites/application/get_favorites_use_case.dart';
import 'package:pet_shop/features/products/domain/product.dart';

class FavoritesViewModel extends ChangeNotifier {
  final GetFavoritesUseCase _getFavorites;
  final DeleteFavoriteUseCase _deleteFavorite;

  FavoritesViewModel({
    required this._getFavorites,
    required this._deleteFavorite,
  });

  List<Product> _favorites = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Product> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadFavorites() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _favorites = await _getFavorites.execute();
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteFavorite(int productId) async {
    await _deleteFavorite.execute(productId);
    _favorites = _favorites.where((item) => item.id != productId).toList();
    notifyListeners();
  }
}
