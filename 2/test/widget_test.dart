import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pet_shop/core/service_locator.dart';
import 'package:pet_shop/features/auth/application/login_use_case.dart';
import 'package:pet_shop/features/auth/domain/auth_repository.dart';
import 'package:pet_shop/features/auth/presentation/login_page.dart';
import 'package:pet_shop/features/auth/presentation/login_view_model.dart';
import 'package:pet_shop/features/cart/application/get_cart_use_case.dart';
import 'package:pet_shop/features/cart/application/update_cart_item_use_case.dart';
import 'package:pet_shop/features/cart/domain/cart_item.dart';
import 'package:pet_shop/features/cart/domain/cart_repository.dart';
import 'package:pet_shop/features/cart/presentation/cart_page.dart';
import 'package:pet_shop/features/cart/presentation/cart_view_model.dart';
import 'package:pet_shop/features/favorites/application/delete_favorite_use_case.dart';
import 'package:pet_shop/features/favorites/application/get_favorites_use_case.dart';
import 'package:pet_shop/features/favorites/application/save_favorite_use_case.dart';
import 'package:pet_shop/features/favorites/domain/favorite_repository.dart';
import 'package:pet_shop/features/favorites/presentation/favorites_page.dart';
import 'package:pet_shop/features/favorites/presentation/favorites_view_model.dart';
import 'package:pet_shop/features/home/presentation/home_page.dart';
import 'package:pet_shop/features/products/application/get_products_use_case.dart';
import 'package:pet_shop/features/products/domain/product.dart';
import 'package:pet_shop/features/products/domain/product_repository.dart';
import 'package:pet_shop/features/products/presentation/product_detail_page.dart';
import 'package:pet_shop/features/products/presentation/products_view_model.dart';

class _FakeAuthRepository implements AuthRepository {
  @override
  Future<void> login(String email, String password) async {
    if (email != 'u20241e401@upc.edu.pe' || password != 'lgranda') {
      throw Exception('Invalid credentials');
    }
  }
}

class _FakeProductRepository implements ProductRepository {
  final List<Product> items = const [
    Product(
      id: 1,
      title: 'Royal Canin Maxi Puppy',
      price: 42.5,
      description: 'Dry food for large breed puppies.',
      image: '',
      category: 'Dog',
      rating: 4.9,
      stock: 5,
    ),
  ];

  @override
  Future<List<Product>> getProducts() async => items;
}

class _FakeFavoriteRepository implements FavoriteRepository {
  final List<Product> _items = [];

  @override
  Future<List<Product>> getFavorites() async => List.unmodifiable(_items);

  @override
  Future<void> saveFavorite(Product product) async {
    _items.removeWhere((e) => e.id == product.id);
    _items.add(product);
  }

  @override
  Future<void> deleteFavorite(int productId) async {
    _items.removeWhere((e) => e.id == productId);
  }
}

class _FakeCartRepository implements CartRepository {
  final List<CartItem> _items = [];

  @override
  Future<List<CartItem>> getCart() async => List.unmodifiable(_items);

  @override
  Future<void> updateCartItem(int productId, int quantity) async {
    _items.removeWhere((e) => e.productId == productId);
    if (quantity > 0) {
      _items.add(
        CartItem(
          productId: productId,
          title: 'Royal Canin Maxi Puppy',
          price: 42.5,
          image: '',
          category: 'Dog',
          quantity: quantity,
        ),
      );
    }
  }
}

void main() {
  late _FakeAuthRepository authRepo;
  late _FakeProductRepository productRepo;
  late _FakeFavoriteRepository favoriteRepo;
  late _FakeCartRepository cartRepo;

  setUp(() async {
    await getIt.reset();
    authRepo = _FakeAuthRepository();
    productRepo = _FakeProductRepository();
    favoriteRepo = _FakeFavoriteRepository();
    cartRepo = _FakeCartRepository();

    getIt.registerFactory<LoginViewModel>(
      () => LoginViewModel(loginUseCase: LoginUseCase(repository: authRepo)),
    );
    getIt.registerFactory<ProductsViewModel>(
      () => ProductsViewModel(
        getProducts: GetProductsUseCase(repository: productRepo),
      ),
    );
    getIt.registerFactory<FavoritesViewModel>(
      () => FavoritesViewModel(
        getFavorites: GetFavoritesUseCase(repository: favoriteRepo),
        deleteFavorite: DeleteFavoriteUseCase(repository: favoriteRepo),
      ),
    );
    getIt.registerFactory<CartViewModel>(
      () => CartViewModel(
        getCart: GetCartUseCase(repository: cartRepo),
        updateCartItem: UpdateCartItemUseCase(repository: cartRepo),
      ),
    );
    getIt.registerLazySingleton<SaveFavoriteUseCase>(
      () => SaveFavoriteUseCase(repository: favoriteRepo),
    );
    getIt.registerLazySingleton<UpdateCartItemUseCase>(
      () => UpdateCartItemUseCase(repository: cartRepo),
    );
  });

  testWidgets('Login navigates to HomePage with 3 tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: LoginPage(viewModel: getIt<LoginViewModel>())),
    );

    await tester.enterText(
      find.byType(TextField).at(0),
      'u20241e401@upc.edu.pe',
    );
    await tester.enterText(find.byType(TextField).at(1), 'lgranda');
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(find.byType(HomePage), findsOneWidget);
    expect(find.text('Products'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);
    expect(find.text('Cart'), findsOneWidget);
  });

  testWidgets('ProductDetailPage adds to favorites and cart with quantity', (
    WidgetTester tester,
  ) async {
    final product = productRepo.items.first;
    await tester.pumpWidget(
      MaterialApp(
        home: ProductDetailPage(
          product: product,
          saveFavorite: getIt<SaveFavoriteUseCase>(),
          updateCartItem: getIt<UpdateCartItemUseCase>(),
        ),
      ),
    );

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);

    await tester.ensureVisible(find.text('Add to Favorites'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add to Favorites'));
    await tester.pumpAndSettle();
    expect((await favoriteRepo.getFavorites()).length, 1);

    ScaffoldMessenger.of(
      tester.element(find.byType(ProductDetailPage)),
    ).hideCurrentSnackBar();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Add to Cart'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add to Cart'));
    await tester.pumpAndSettle();
    final cart = await cartRepo.getCart();
    expect(cart.length, 1);
    expect(cart.first.quantity, 2);
  });

  testWidgets('FavoritesPage lists and removes saved products', (
    WidgetTester tester,
  ) async {
    await favoriteRepo.saveFavorite(productRepo.items.first);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FavoritesPage(viewModel: getIt<FavoritesViewModel>()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Royal Canin Maxi Puppy'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();

    expect((await favoriteRepo.getFavorites()).isEmpty, isTrue);
    expect(find.text('No favorite products saved yet.'), findsOneWidget);
  });

  testWidgets('CartPage updates quantity and calculates total', (
    WidgetTester tester,
  ) async {
    await cartRepo.updateCartItem(1, 2);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: CartPage(viewModel: getIt<CartViewModel>())),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('\$85.00'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    expect(find.text('\$127.50'), findsOneWidget);
  });
}
