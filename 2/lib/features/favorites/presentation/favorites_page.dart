import 'package:flutter/material.dart';
import 'package:pet_shop/features/favorites/presentation/favorite_card.dart';
import 'package:pet_shop/features/favorites/presentation/favorites_view_model.dart';

class FavoritesPage extends StatefulWidget {
  final FavoritesViewModel viewModel;

  const FavoritesPage({super.key, required this.viewModel});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (context, _) {
        final favorites = widget.viewModel.favorites;
        final isLoading = widget.viewModel.isLoading;
        final errorMessage = widget.viewModel.errorMessage;

        if (isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (errorMessage != null) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(errorMessage, textAlign: TextAlign.center),
            ),
          );
        }

        if (favorites.isEmpty) {
          return const Center(child: Text('No favorite products saved yet.'));
        }

        return ListView.builder(
          itemCount: favorites.length,
          itemBuilder: (context, index) {
            final item = favorites[index];
            return FavoriteCard(
              item: item,
              onDeletePressed: () async {
                await widget.viewModel.deleteFavorite(item.id);
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${item.title} removed from favorites.')),
                );
              },
            );
          },
        );
      },
    );
  }
}
