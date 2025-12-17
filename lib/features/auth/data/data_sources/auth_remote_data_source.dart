import 'package:dio/dio.dart';
import 'package:login_signup_using_clean_architecture/core/database/api/end_ponits.dart';
import 'package:login_signup_using_clean_architecture/core/errors/exceptions.dart';
import 'package:login_signup_using_clean_architecture/features/auth/data/models/auth_model.dart';

import '../../../../core/database/api/api_consumer.dart';
import '../../../../core/database/api/api_interpreter.dart';
import '../models/signup_model.dart';

class AuthRemoteDataSource {
  final ApiConsumer api;

  AuthRemoteDataSource({required this.api});

  Future login({required String email, required String password}) async {
    try {
      final response = await api.post(
        EndPoint.login,
        data: {ApiKey.email: email, ApiKey.password: password},
      );
      ApiInterpreter.checkResponseStatus(response);
      return AuthModel.fromJson(response);
    } on DioException catch (e) {
      handleDioException(e);
    }
  }

  register({
    required SignupModel model,
  }) async {
    try {
      final response = await api.post(
        EndPoint.register,
        data: {
          ApiKey.name: model.name,
          ApiKey.email: model.email,
          ApiKey.password: model.password,
          ApiKey.profileImage : model.profileImage,
          ApiKey.gender: model.gender,
          ApiKey.nationalId: model.nationalId,
          ApiKey.phone: model.phone,
        },
      );
      return AuthModel.fromJson(response);
    } on DioException catch (e) {
      handleDioException(e);
    }
  }
}
