import 'package:get_it/get_it.dart';
import 'package:pet_shop/core/session/auth_session.dart';
import 'package:pet_shop/features/auth/application/login_use_case.dart';
import 'package:pet_shop/features/auth/domain/auth_repository.dart';
import 'package:pet_shop/features/auth/infrastructure/auth_api.dart';
import 'package:pet_shop/features/auth/infrastructure/auth_repository_impl.dart';
import 'package:pet_shop/features/auth/presentation/login_view_model.dart';
import 'package:pet_shop/features/cart/application/get_cart_use_case.dart';
import 'package:pet_shop/features/cart/application/update_cart_item_use_case.dart';
import 'package:pet_shop/features/cart/domain/cart_repository.dart';
import 'package:pet_shop/features/cart/infrastructure/cart_api.dart';
import 'package:pet_shop/features/cart/infrastructure/cart_repository_impl.dart';
import 'package:pet_shop/features/cart/presentation/cart_view_model.dart';
import 'package:pet_shop/features/favorites/application/delete_favorite_use_case.dart';
import 'package:pet_shop/features/favorites/application/get_favorites_use_case.dart';
import 'package:pet_shop/features/favorites/application/save_favorite_use_case.dart';
import 'package:pet_shop/features/favorites/domain/favorite_repository.dart';
import 'package:pet_shop/features/favorites/infrastructure/app_database.dart';
import 'package:pet_shop/features/favorites/infrastructure/favorite_dao.dart';
import 'package:pet_shop/features/favorites/infrastructure/favorite_repository_impl.dart';
import 'package:pet_shop/features/favorites/presentation/favorites_view_model.dart';
import 'package:pet_shop/features/products/application/get_products_use_case.dart';
import 'package:pet_shop/features/products/domain/product_repository.dart';
import 'package:pet_shop/features/products/infrastructure/product_api.dart';
import 'package:pet_shop/features/products/infrastructure/product_repository_impl.dart';
import 'package:pet_shop/features/products/presentation/products_view_model.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<AuthSession>(() => AuthSession());
  getIt.registerLazySingleton<AuthApi>(() => AuthApi());
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      api: getIt<AuthApi>(),
      session: getIt<AuthSession>(),
    ),
  );
  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(repository: getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<ProductApi>(() => ProductApi());
  getIt.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(api: getIt<ProductApi>()),
  );
  getIt.registerLazySingleton<GetProductsUseCase>(
    () => GetProductsUseCase(repository: getIt<ProductRepository>()),
  );

  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());
  getIt.registerLazySingleton<FavoriteDao>(
    () => FavoriteDao(appDatabase: getIt<AppDatabase>()),
  );
  getIt.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(dao: getIt<FavoriteDao>()),
  );
  getIt.registerLazySingleton<GetFavoritesUseCase>(
    () => GetFavoritesUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton<SaveFavoriteUseCase>(
    () => SaveFavoriteUseCase(repository: getIt<FavoriteRepository>()),
  );
  getIt.registerLazySingleton<DeleteFavoriteUseCase>(
    () => DeleteFavoriteUseCase(repository: getIt<FavoriteRepository>()),
  );

  getIt.registerLazySingleton<CartApi>(
    () => CartApi(session: getIt<AuthSession>()),
  );
  getIt.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(api: getIt<CartApi>()),
  );
  getIt.registerLazySingleton<GetCartUseCase>(
    () => GetCartUseCase(repository: getIt<CartRepository>()),
  );
  getIt.registerLazySingleton<UpdateCartItemUseCase>(
    () => UpdateCartItemUseCase(repository: getIt<CartRepository>()),
  );

  getIt.registerFactory<LoginViewModel>(
    () => LoginViewModel(loginUseCase: getIt<LoginUseCase>()),
  );
  getIt.registerFactory<ProductsViewModel>(
    () => ProductsViewModel(getProducts: getIt<GetProductsUseCase>()),
  );
  getIt.registerFactory<FavoritesViewModel>(
    () => FavoritesViewModel(
      getFavorites: getIt<GetFavoritesUseCase>(),
      deleteFavorite: getIt<DeleteFavoriteUseCase>(),
    ),
  );
  getIt.registerFactory<CartViewModel>(
    () => CartViewModel(
      getCart: getIt<GetCartUseCase>(),
      updateCartItem: getIt<UpdateCartItemUseCase>(),
    ),
  );
}
