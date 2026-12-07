import 'package:book_verse_app/features/books/domain/book_repository.dart';

class DeleteFavoriteBookUseCase {
  final BookRepository _repository;

  const DeleteFavoriteBookUseCase({required BookRepository repository})
    : _repository = repository;

  Future<void> execute(String bookKey) async {
    return _repository.deleteFavoriteBook(bookKey);
  }
}
