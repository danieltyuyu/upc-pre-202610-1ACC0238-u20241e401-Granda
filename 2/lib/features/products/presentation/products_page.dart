import 'package:flutter/material.dart';
import 'package:pet_shop/core/service_locator.dart';
import 'package:pet_shop/features/cart/application/update_cart_item_use_case.dart';
import 'package:pet_shop/features/favorites/application/save_favorite_use_case.dart';
import 'package:pet_shop/features/products/presentation/product_card.dart';
import 'package:pet_shop/features/products/presentation/product_detail_page.dart';
import 'package:pet_shop/features/products/presentation/products_view_model.dart';

class ProductsPage extends StatefulWidget {
  final ProductsViewModel viewModel;

  const ProductsPage({super.key, required this.viewModel});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final products = widget.viewModel.products;
        final isLoading = widget.viewModel.isLoading;
        final errorMessage = widget.viewModel.errorMessage;

        if (isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (errorMessage != null) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(errorMessage, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  FilledButton.tonal(
                    onPressed: widget.viewModel.loadProducts,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        if (products.isEmpty) {
          return const Center(child: Text('No products available.'));
        }

        return RefreshIndicator(
          onRefresh: widget.viewModel.loadProducts,
          child: ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return ProductCard(
                item: product,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder:
                          (_) => ProductDetailPage(
                            product: product,
                            saveFavorite: getIt<SaveFavoriteUseCase>(),
                            updateCartItem: getIt<UpdateCartItemUseCase>(),
                          ),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
