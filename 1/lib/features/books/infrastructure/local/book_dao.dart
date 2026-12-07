import 'package:book_verse_app/features/books/infrastructure/local/app_database.dart';
import 'package:book_verse_app/features/books/infrastructure/local/book_entity.dart';
import 'package:sqflite/sqflite.dart';

class BookDao {
  final AppDatabase _appDatabase;

  const BookDao({required AppDatabase appDatabase}) : _appDatabase = appDatabase;

  Future<void> insertBook(BookEntity book) async {
    final db = await _appDatabase.database;
    await db.insert(
      'books',
      book.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deleteBook(String bookKey) async {
    final db = await _appDatabase.database;
    await db.delete(
      'books',
      where: 'book_key = ?',
      whereArgs: [bookKey],
    );
  }

  Future<List<BookEntity>> getAllBooks() async {
    final db = await _appDatabase.database;
    final maps = await db.query('books', orderBy: 'title ASC');
    return maps.map((map) => BookEntity.fromMap(map)).toList();
  }
}
