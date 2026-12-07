import 'package:book_verse_app/features/books/application/delete_favorite_book_use_case.dart';
import 'package:book_verse_app/features/books/application/get_favorite_books_use_case.dart';
import 'package:book_verse_app/features/books/domain/book.dart';
import 'package:flutter/material.dart';

class FavoriteBooksViewModel extends ChangeNotifier {
  final GetFavoriteBooksUseCase _getFavoriteBooks;
  final DeleteFavoriteBookUseCase _deleteFavoriteBook;

  FavoriteBooksViewModel({
    required GetFavoriteBooksUseCase getFavoriteBooks,
    required DeleteFavoriteBookUseCase deleteFavoriteBook,
  }) : _getFavoriteBooks = getFavoriteBooks,
       _deleteFavoriteBook = deleteFavoriteBook;

  List<Book> _books = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Book> get books => _books;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadFavorites() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _books = await _getFavoriteBooks.execute();
    } catch (e) {
      _errorMessage = 'Error loading favorite books: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteFavorite(String bookKey) async {
    await _deleteFavoriteBook.execute(bookKey);
    _books = _books.where((book) => book.key != bookKey).toList();
    notifyListeners();
  }
}
