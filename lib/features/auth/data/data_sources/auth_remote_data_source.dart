import 'package:dio/dio.dart';
import 'package:login_signup_using_clean_architecture/core/database/api/end_ponits.dart';
import 'package:login_signup_using_clean_architecture/core/errors/exceptions.dart';
import 'package:login_signup_using_clean_architecture/features/auth/data/models/auth_model.dart';

import '../../../../core/database/api/api_consumer.dart';
import '../../../../core/database/api/api_interpreter.dart';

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
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await api.post(
        EndPoint.register,
        data: {
          ApiKey.name: name,
          ApiKey.email: email,
          ApiKey.password: password,
          ApiKey.profileImage : ApiKey.testProfileImage,
          // Change here after every register.
          ApiKey.gender: 'male',
          ApiKey.nationalId: '30001113334565',
          ApiKey.phone: '01288368888',
        },
      );
      return AuthModel.fromJson(response);
    } on DioException catch (e) {
      handleDioException(e);
    }
  }
}
