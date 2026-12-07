import 'package:pet_shop/features/auth/domain/auth_repository.dart';

class LoginUseCase {
  final AuthRepository _repository;

  const LoginUseCase({required this._repository});

  Future<void> execute(String email, String password) async {
    return _repository.login(email, password);
  }
}
