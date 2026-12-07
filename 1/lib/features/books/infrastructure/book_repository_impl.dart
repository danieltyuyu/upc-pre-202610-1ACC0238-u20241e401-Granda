import 'package:book_verse_app/features/books/domain/book.dart';
import 'package:book_verse_app/features/books/domain/book_repository.dart';
import 'package:book_verse_app/features/books/infrastructure/local/book_dao.dart';
import 'package:book_verse_app/features/books/infrastructure/local/book_entity.dart';
import 'package:book_verse_app/features/books/infrastructure/remote/book_api.dart';

class BookRepositoryImpl implements BookRepository {
  final BookApi _api;
  final BookDao _dao;

  const BookRepositoryImpl({
    required BookApi api,
    required BookDao dao,
  }) : _api = api,
       _dao = dao;

  @override
  Future<List<Book>> searchBooks(String query) async {
    final dtos = await _api.searchBooks(query);
    return dtos
        .map(
          (dto) => Book(
            key: dto.key,
            title: dto.title,
            authorName: dto.authorName,
            authorKey: dto.authorKey,
            firstPublishYear: dto.firstPublishYear,
            editionCount: dto.editionCount,
            coverI: dto.coverI,
          ),
        )
        .toList();
  }

  @override
  Future<List<Book>> getFavoriteBooks() async {
    final entities = await _dao.getAllBooks();
    return entities
        .map(
          (entity) => Book(
            key: entity.bookKey,
            title: entity.title,
            authorName: entity.authorName,
            authorKey: entity.authorKey,
            firstPublishYear: entity.firstPublishYear,
            editionCount: entity.editionCount,
            coverI: entity.coverI,
          ),
        )
        .toList();
  }

  @override
  Future<void> saveFavoriteBook(Book book) async {
    final entity = BookEntity(
      bookKey: book.key,
      title: book.title,
      authorName: book.authorName,
      authorKey: book.authorKey,
      firstPublishYear: book.firstPublishYear,
      editionCount: book.editionCount,
      coverI: book.coverI,
    );
    await _dao.insertBook(entity);
  }

  @override
  Future<void> deleteFavoriteBook(String bookKey) async {
    await _dao.deleteBook(bookKey);
  }
}
