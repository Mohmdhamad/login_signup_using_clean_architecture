import 'package:dartz/dartz.dart';
import 'package:login_signup_using_clean_architecture/core/errors/failure.dart';
import 'package:login_signup_using_clean_architecture/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:login_signup_using_clean_architecture/features/auth/domain/entities/user_entity.dart';
import 'package:login_signup_using_clean_architecture/features/auth/domain/repositories/auth_repo.dart';

import '../../../../core/errors/exceptions.dart';
import '../data_sources/auth_local_data_source.dart';
import '../models/signup_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  }) async {
    try {
      final model = await remoteDataSource.login(
        email: email,
        password: password,
      );
      return Right(model.user);
    } on ServerException catch (e) {
      return Left(Failure(errMessage: e.errorModel.errorMessage));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> register({
    required SignupModel signupModel,
  }) async {
    try {
      final result = await remoteDataSource.register(
        model: signupModel
      );

      return Right(result.user);
    } on ServerException catch (e) {
      return Left(Failure(errMessage: e.errorModel.errorMessage));
    }
  }

  @override
  Future<void> saveToken(String token) async {
    await localDataSource.saveToken(token: token);
  }

  @override
  String? getToken() {
    return localDataSource.getToken();
  }

  @override
  Future<void> logout() async {
    await localDataSource.clearToken();
  }
}
