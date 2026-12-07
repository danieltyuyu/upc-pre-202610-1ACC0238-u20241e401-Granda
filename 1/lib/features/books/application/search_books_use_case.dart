import 'package:book_verse_app/features/books/domain/book.dart';
import 'package:book_verse_app/features/books/domain/book_repository.dart';

class SearchBooksUseCase {
  final BookRepository _repository;

  const SearchBooksUseCase({required BookRepository repository})
    : _repository = repository;

  Future<List<Book>> execute(String query) async {
    return _repository.searchBooks(query);
  }
}
