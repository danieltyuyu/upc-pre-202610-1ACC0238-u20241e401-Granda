import 'package:book_verse_app/features/books/domain/book.dart';
import 'package:book_verse_app/features/books/presentation/book_card.dart';
import 'package:book_verse_app/features/books/presentation/show_books_view_model.dart';
import 'package:flutter/material.dart';

class ShowBooksPage extends StatefulWidget {
  final ShowBooksViewModel viewModel;

  const ShowBooksPage({super.key, required this.viewModel});

  @override
  State<ShowBooksPage> createState() => _ShowBooksPageState();
}

class _ShowBooksPageState extends State<ShowBooksPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _confirmSaveBook(Book book) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Save Favorite Book'),
          content: Text(
            'Do you want to save "${book.title}" to your favorite books?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Confirm'),
            ),
          ],
        );
      },
    );

    if (!mounted) return;

    if (confirmed == true) {
      await widget.viewModel.saveFavorite(book);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Confirmed: "${book.title}" saved to favorites.'),
        ),
      );
    } else if (confirmed == false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cancelled: The book was not saved.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Show Books'),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: widget.viewModel,
          builder: (context, _) {
            final books = widget.viewModel.books;
            final isLoading = widget.viewModel.isLoading;
            final errorMessage = widget.viewModel.errorMessage;
            final hasSearched = widget.viewModel.hasSearched;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'Book title or author',
                            hintText: 'e.g. harry potter',
                            prefixIcon: Icon(Icons.search),
                          ),
                          textInputAction: TextInputAction.search,
                          onSubmitted:
                              (value) => widget.viewModel.searchBooks(value),
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        onPressed:
                            isLoading
                                ? null
                                : () => widget.viewModel.searchBooks(
                                  _searchController.text,
                                ),
                        icon: const Icon(Icons.search),
                        label: const Text('Search'),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child:
                      isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : errorMessage != null
                          ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Text(
                                errorMessage,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          )
                          : books.isEmpty
                          ? Center(
                            child: Text(
                              hasSearched
                                  ? 'No books found for your search.'
                                  : 'Enter a book title or author and press Search.',
                            ),
                          )
                          : ListView.builder(
                            itemCount: books.length,
                            itemBuilder: (context, index) {
                              final book = books[index];
                              return BookCard(
                                item: book,
                                onSavePressed: () => _confirmSaveBook(book),
                              );
                            },
                          ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
