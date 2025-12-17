import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';

import '../../data/models/signup_model.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repo.dart';

class RegisterUseCase {
  final AuthRepository repository;
  RegisterUseCase({required this.repository});
  Future<Either<Failure, UserEntity>> register({
    required SignupModel signupModel,
  }) async {
    return repository.register(signupModel: signupModel);
  }

  Future<void> saveToken(String token) async {
    await repository.saveToken(token);
  }
}
