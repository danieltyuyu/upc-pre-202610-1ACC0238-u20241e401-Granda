import 'package:book_verse_app/features/books/domain/book.dart';
import 'package:book_verse_app/features/books/domain/book_repository.dart';

class SaveFavoriteBookUseCase {
  final BookRepository _repository;

  const SaveFavoriteBookUseCase({required BookRepository repository})
    : _repository = repository;

  Future<void> execute(Book book) async {
    return _repository.saveFavoriteBook(book);
  }
}
