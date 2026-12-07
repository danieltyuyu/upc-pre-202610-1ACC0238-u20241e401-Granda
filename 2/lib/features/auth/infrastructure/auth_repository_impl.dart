import 'package:pet_shop/core/session/auth_session.dart';
import 'package:pet_shop/features/auth/domain/auth_repository.dart';
import 'package:pet_shop/features/auth/infrastructure/auth_api.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthApi _api;
  final AuthSession _session;

  const AuthRepositoryImpl({
    required this._api,
    required this._session,
  });

  @override
  Future<void> login(String email, String password) async {
    final token = await _api.login(email, password);
    _session.setToken(token);
  }
}
