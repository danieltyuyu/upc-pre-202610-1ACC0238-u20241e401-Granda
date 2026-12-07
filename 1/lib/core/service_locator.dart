import 'package:book_verse_app/features/books/application/delete_favorite_book_use_case.dart';
import 'package:book_verse_app/features/books/application/get_favorite_books_use_case.dart';
import 'package:book_verse_app/features/books/application/save_favorite_book_use_case.dart';
import 'package:book_verse_app/features/books/application/search_books_use_case.dart';
import 'package:book_verse_app/features/books/domain/book_repository.dart';
import 'package:book_verse_app/features/books/infrastructure/book_repository_impl.dart';
import 'package:book_verse_app/features/books/infrastructure/local/app_database.dart';
import 'package:book_verse_app/features/books/infrastructure/local/book_dao.dart';
import 'package:book_verse_app/features/books/infrastructure/remote/book_api.dart';
import 'package:book_verse_app/features/books/presentation/favorite_books_view_model.dart';
import 'package:book_verse_app/features/books/presentation/show_books_view_model.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<BookApi>(() => BookApi());
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());
  getIt.registerLazySingleton<BookDao>(
    () => BookDao(appDatabase: getIt<AppDatabase>()),
  );

  getIt.registerLazySingleton<BookRepository>(
    () => BookRepositoryImpl(
      api: getIt<BookApi>(),
      dao: getIt<BookDao>(),
    ),
  );

  getIt.registerLazySingleton<SearchBooksUseCase>(
    () => SearchBooksUseCase(repository: getIt<BookRepository>()),
  );
  getIt.registerLazySingleton<GetFavoriteBooksUseCase>(
    () => GetFavoriteBooksUseCase(repository: getIt<BookRepository>()),
  );
  getIt.registerLazySingleton<SaveFavoriteBookUseCase>(
    () => SaveFavoriteBookUseCase(repository: getIt<BookRepository>()),
  );
  getIt.registerLazySingleton<DeleteFavoriteBookUseCase>(
    () => DeleteFavoriteBookUseCase(repository: getIt<BookRepository>()),
  );

  getIt.registerFactory<ShowBooksViewModel>(
    () => ShowBooksViewModel(
      searchBooks: getIt<SearchBooksUseCase>(),
      saveFavoriteBook: getIt<SaveFavoriteBookUseCase>(),
    ),
  );

  getIt.registerFactory<FavoriteBooksViewModel>(
    () => FavoriteBooksViewModel(
      getFavoriteBooks: getIt<GetFavoriteBooksUseCase>(),
      deleteFavoriteBook: getIt<DeleteFavoriteBookUseCase>(),
    ),
  );
}
