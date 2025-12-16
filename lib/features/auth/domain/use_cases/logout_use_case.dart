import '../repositories/auth_repo.dart';

class LogoutUseCase {
  final AuthRepository repository;

  LogoutUseCase({required this.repository});
  Future<void> logout() async {
    await repository.logout();
  }
}
