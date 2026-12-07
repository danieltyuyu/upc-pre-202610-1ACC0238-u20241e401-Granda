import 'package:flutter/material.dart';
import 'package:pet_shop/features/cart/application/get_cart_use_case.dart';
import 'package:pet_shop/features/cart/application/update_cart_item_use_case.dart';
import 'package:pet_shop/features/cart/domain/cart_item.dart';

class CartViewModel extends ChangeNotifier {
  final GetCartUseCase _getCart;
  final UpdateCartItemUseCase _updateCartItem;

  CartViewModel({
    required this._getCart,
    required this._updateCartItem,
  });

  List<CartItem> _items = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<CartItem> get items => _items;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  double get total =>
      _items.fold(0.0, (sum, item) => sum + (item.price * item.quantity));

  Future<void> loadCart() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _items = await _getCart.execute();
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateQuantity(int productId, int newQuantity) async {
    _errorMessage = null;
    try {
      await _updateCartItem.execute(productId, newQuantity);
      _items = await _getCart.execute();
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      notifyListeners();
    }
  }
}
