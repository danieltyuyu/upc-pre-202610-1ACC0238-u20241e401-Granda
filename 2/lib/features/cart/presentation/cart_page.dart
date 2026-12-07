import 'package:flutter/material.dart';
import 'package:pet_shop/features/cart/presentation/cart_item_card.dart';
import 'package:pet_shop/features/cart/presentation/cart_view_model.dart';

class CartPage extends StatefulWidget {
  final CartViewModel viewModel;

  const CartPage({super.key, required this.viewModel});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadCart();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final items = widget.viewModel.items;
        final isLoading = widget.viewModel.isLoading;
        final errorMessage = widget.viewModel.errorMessage;
        final total = widget.viewModel.total;

        if (isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (errorMessage != null && items.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(errorMessage, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  FilledButton.tonal(
                    onPressed: widget.viewModel.loadCart,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        if (items.isEmpty) {
          return const Center(child: Text('Your cart is empty.'));
        }

        return Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: widget.viewModel.loadCart,
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return CartItemCard(
                      item: item,
                      onIncrement: () {
                        widget.viewModel.updateQuantity(
                          item.productId,
                          item.quantity + 1,
                        );
                      },
                      onDecrement: () {
                        widget.viewModel.updateQuantity(
                          item.productId,
                          item.quantity - 1,
                        );
                      },
                    );
                  },
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                border: Border(
                  top: BorderSide(color: colorScheme.outlineVariant),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total',
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '\$${total.toStringAsFixed(2)}',
                    style: textTheme.titleLarge?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
