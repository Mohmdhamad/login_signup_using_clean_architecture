import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repo.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase({required this.repository});

  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  }) async {
    return await repository.login(email: email, password: password);
  }

  Future<void> saveToken(String token) async {
    await repository.saveToken(token);
  }
}
