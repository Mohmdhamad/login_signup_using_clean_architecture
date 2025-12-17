import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';

import '../../data/models/signup_model.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  });
  Future<Either<Failure, UserEntity>> register({
    required SignupModel signupModel,
  });
  Future<void> saveToken(String token);
  String? getToken();
  Future<void> logout();
}
