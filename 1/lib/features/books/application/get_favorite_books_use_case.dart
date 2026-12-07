import 'package:book_verse_app/features/books/domain/book.dart';
import 'package:book_verse_app/features/books/domain/book_repository.dart';

class GetFavoriteBooksUseCase {
  final BookRepository _repository;

  const GetFavoriteBooksUseCase({required BookRepository repository})
    : _repository = repository;

  Future<List<Book>> execute() async {
    return _repository.getFavoriteBooks();
  }
}
