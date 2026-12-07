import 'package:flutter/material.dart';
import 'package:pet_shop/core/service_locator.dart';
import 'package:pet_shop/features/auth/presentation/login_page.dart';
import 'package:pet_shop/features/auth/presentation/login_view_model.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PetShop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF006D77),
          brightness: Brightness.light,
        ),
      ),
      home: LoginPage(viewModel: getIt<LoginViewModel>()),
    );
  }
}
