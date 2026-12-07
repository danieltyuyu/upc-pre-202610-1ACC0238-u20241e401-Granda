import 'package:book_verse_app/features/books/domain/book.dart';
import 'package:book_verse_app/features/books/presentation/favorite_book_card.dart';
import 'package:book_verse_app/features/books/presentation/favorite_books_view_model.dart';
import 'package:flutter/material.dart';

class FavoriteBooksPage extends StatefulWidget {
  final FavoriteBooksViewModel viewModel;

  const FavoriteBooksPage({super.key, required this.viewModel});

  @override
  State<FavoriteBooksPage> createState() => _FavoriteBooksPageState();
}

class _FavoriteBooksPageState extends State<FavoriteBooksPage> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadFavorites();
  }

  Future<void> _confirmDeleteBook(Book book) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Favorite Book'),
          content: Text(
            'Do you want to remove "${book.title}" from your favorite books?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(dialogContext).colorScheme.error,
              ),
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );

    if (!mounted) return;

    if (confirmed == true) {
      await widget.viewModel.deleteFavorite(book.key);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Confirmed: "${book.title}" removed from favorites.',
          ),
        ),
      );
    } else if (confirmed == false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cancelled: The book was not deleted.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Books'),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: widget.viewModel,
          builder: (context, _) {
            final books = widget.viewModel.books;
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

            if (books.isEmpty) {
              return const Center(
                child: Text('No favorite books saved yet.'),
              );
            }

            return ListView.builder(
              itemCount: books.length,
              itemBuilder: (context, index) {
                final book = books[index];
                return FavoriteBookCard(
                  item: book,
                  onDeletePressed: () => _confirmDeleteBook(book),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
