import 'package:flutter/material.dart';
import 'package:pet_shop/features/cart/presentation/cart_page.dart';
import 'package:pet_shop/features/cart/presentation/cart_view_model.dart';
import 'package:pet_shop/features/favorites/presentation/favorites_page.dart';
import 'package:pet_shop/features/favorites/presentation/favorites_view_model.dart';
import 'package:pet_shop/features/products/presentation/products_page.dart';
import 'package:pet_shop/features/products/presentation/products_view_model.dart';

class HomePage extends StatefulWidget {
  final ProductsViewModel productsViewModel;
  final FavoritesViewModel favoritesViewModel;
  final CartViewModel cartViewModel;

  const HomePage({
    super.key,
    required this.productsViewModel,
    required this.favoritesViewModel,
    required this.cartViewModel,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    if (_tabController.index == 1) {
      widget.favoritesViewModel.loadFavorites();
    } else if (_tabController.index == 2) {
      widget.cartViewModel.loadCart();
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PetShop'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.storefront_outlined), text: 'Products'),
            Tab(icon: Icon(Icons.favorite_outline), text: 'Favorites'),
            Tab(icon: Icon(Icons.shopping_cart_outlined), text: 'Cart'),
          ],
        ),
      ),
      body: SafeArea(
        child: TabBarView(
          controller: _tabController,
          children: [
            ProductsPage(viewModel: widget.productsViewModel),
            FavoritesPage(viewModel: widget.favoritesViewModel),
            CartPage(viewModel: widget.cartViewModel),
          ],
        ),
      ),
    );
  }
}
