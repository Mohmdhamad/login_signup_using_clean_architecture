import 'package:login_signup_using_clean_architecture/features/auth/domain/repositories/auth_repo.dart';

class LoginUseCase {
  final AuthRepository repository;
  LoginUseCase({required this.repository});
  call({required String email, required String password}) {
    return repository.login(email: email, password: password);
  }

  Future<void> saveToken(String token) async {
    await repository.saveToken(token);
  }
}
