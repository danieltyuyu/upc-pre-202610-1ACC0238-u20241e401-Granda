import 'package:book_verse_app/core/service_locator.dart';
import 'package:book_verse_app/features/books/application/delete_favorite_book_use_case.dart';
import 'package:book_verse_app/features/books/application/get_favorite_books_use_case.dart';
import 'package:book_verse_app/features/books/application/save_favorite_book_use_case.dart';
import 'package:book_verse_app/features/books/application/search_books_use_case.dart';
import 'package:book_verse_app/features/books/domain/book.dart';
import 'package:book_verse_app/features/books/domain/book_repository.dart';
import 'package:book_verse_app/features/books/presentation/favorite_books_page.dart';
import 'package:book_verse_app/features/books/presentation/favorite_books_view_model.dart';
import 'package:book_verse_app/features/books/presentation/show_books_page.dart';
import 'package:book_verse_app/features/books/presentation/show_books_view_model.dart';
import 'package:book_verse_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeBookRepository implements BookRepository {
  final List<Book> _favorites = [];
  final List<Book> _searchResults = const [
    Book(
      key: '/works/OL82563W',
      title: "Harry Potter and the Philosopher's Stone",
      authorName: 'J. K. Rowling',
      authorKey: 'OL23919A',
      firstPublishYear: 1997,
      editionCount: 312,
      coverI: null,
    ),
  ];

  @override
  Future<List<Book>> searchBooks(String query) async {
    return _searchResults;
  }

  @override
  Future<List<Book>> getFavoriteBooks() async {
    return List.unmodifiable(_favorites);
  }

  @override
  Future<void> saveFavoriteBook(Book book) async {
    _favorites.removeWhere((b) => b.key == book.key);
    _favorites.add(book);
  }

  @override
  Future<void> deleteFavoriteBook(String bookKey) async {
    _favorites.removeWhere((b) => b.key == bookKey);
  }
}

void main() {
  setUp(() async {
    await getIt.reset();
    setupDependencies();
  });

  testWidgets('HomePage displays branding, drawer options, and buttons', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('BookVerseApp'), findsOneWidget);
    expect(find.text('Show Books'), findsOneWidget);
    expect(find.text('Favorite Books'), findsOneWidget);
  });

  testWidgets('ShowBooksPage searches books and confirms saving favorite', (
    WidgetTester tester,
  ) async {
    final repo = _FakeBookRepository();
    final viewModel = ShowBooksViewModel(
      searchBooks: SearchBooksUseCase(repository: repo),
      saveFavoriteBook: SaveFavoriteBookUseCase(repository: repo),
    );

    await tester.pumpWidget(
      MaterialApp(home: ShowBooksPage(viewModel: viewModel)),
    );

    await tester.enterText(find.byType(TextField), 'harry potter');
    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();

    expect(
      find.text("Harry Potter and the Philosopher's Stone"),
      findsOneWidget,
    );
    expect(find.text('Author: J. K. Rowling'), findsOneWidget);
    expect(find.text('Author Key: OL23919A'), findsOneWidget);
    expect(find.text('First Publish Year: 1997'), findsOneWidget);
    expect(find.text('Editions: 312'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.bookmark_add_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Save Favorite Book'), findsOneWidget);
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();

    expect((await repo.getFavoriteBooks()).length, 1);
    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets('FavoriteBooksPage loads favorites without ListTile and deletes', (
    WidgetTester tester,
  ) async {
    final repo = _FakeBookRepository();
    await repo.saveFavoriteBook(
      const Book(
        key: '/works/OL82563W',
        title: "Harry Potter and the Philosopher's Stone",
        authorName: 'J. K. Rowling',
        authorKey: 'OL23919A',
        firstPublishYear: 1997,
        editionCount: 312,
        coverI: null,
      ),
    );

    final viewModel = FavoriteBooksViewModel(
      getFavoriteBooks: GetFavoriteBooksUseCase(repository: repo),
      deleteFavoriteBook: DeleteFavoriteBookUseCase(repository: repo),
    );

    await tester.pumpWidget(
      MaterialApp(home: FavoriteBooksPage(viewModel: viewModel)),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ListTile), findsNothing);
    expect(
      find.text("Harry Potter and the Philosopher's Stone"),
      findsOneWidget,
    );
    expect(find.text('Author: J. K. Rowling'), findsOneWidget);
    expect(find.text('Author Key: OL23919A'), findsOneWidget);
    expect(find.text('First Publish Year: 1997'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();

    expect(find.text('Delete Favorite Book'), findsOneWidget);
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();

    expect((await repo.getFavoriteBooks()).isEmpty, isTrue);
    expect(find.text('No favorite books saved yet.'), findsOneWidget);
  });
}
