import 'package:book_verse_app/features/books/application/save_favorite_book_use_case.dart';
import 'package:book_verse_app/features/books/application/search_books_use_case.dart';
import 'package:book_verse_app/features/books/domain/book.dart';
import 'package:flutter/material.dart';

class ShowBooksViewModel extends ChangeNotifier {
  final SearchBooksUseCase _searchBooks;
  final SaveFavoriteBookUseCase _saveFavoriteBook;

  ShowBooksViewModel({
    required SearchBooksUseCase searchBooks,
    required SaveFavoriteBookUseCase saveFavoriteBook,
  }) : _searchBooks = searchBooks,
       _saveFavoriteBook = saveFavoriteBook;

  List<Book> _books = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool _hasSearched = false;

  List<Book> get books => _books;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasSearched => _hasSearched;

  Future<void> searchBooks(String query) async {
    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty) {
      _books = [];
      _errorMessage = 'Please enter a book title or author name.';
      _hasSearched = true;
      notifyListeners();
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    _hasSearched = true;
    notifyListeners();

    try {
      _books = await _searchBooks.execute(trimmedQuery);
    } catch (e) {
      _errorMessage = 'Error loading books: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> saveFavorite(Book book) async {
    await _saveFavoriteBook.execute(book);
  }
}
