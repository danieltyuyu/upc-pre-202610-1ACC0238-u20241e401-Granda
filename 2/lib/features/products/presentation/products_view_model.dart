import 'package:flutter/material.dart';
import 'package:pet_shop/features/products/application/get_products_use_case.dart';
import 'package:pet_shop/features/products/domain/product.dart';

class ProductsViewModel extends ChangeNotifier {
  final GetProductsUseCase _getProducts;

  ProductsViewModel({required this._getProducts});

  List<Product> _products = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadProducts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _products = await _getProducts.execute();
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
