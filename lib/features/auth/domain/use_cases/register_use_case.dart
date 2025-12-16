import 'package:dartz/dartz.dart';

import '../entities/user_entity.dart';
import '../repositories/auth_repo.dart';

class RegisterUseCase {
  final AuthRepository repository;
  RegisterUseCase({required this.repository});
  Future<Either<String, UserEntity>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    return repository.register(name: name, email: email, password: password);
  }

  Future<void> saveToken(String token) async {
    await repository.saveToken(token);
  }
}
