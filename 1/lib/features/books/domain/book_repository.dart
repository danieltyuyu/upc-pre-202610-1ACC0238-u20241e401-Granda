import 'package:book_verse_app/features/books/domain/book.dart';

abstract class BookRepository {
  Future<List<Book>> searchBooks(String query);
  Future<List<Book>> getFavoriteBooks();
  Future<void> saveFavoriteBook(Book book);
  Future<void> deleteFavoriteBook(String bookKey);
}
