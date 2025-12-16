import 'user_model.dart';

import '../../../../core/database/api/end_ponits.dart';

class AuthModel {
  final String status;
  final String message;
  final UserModel user;

  AuthModel({required this.status, required this.message, required this.user});

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      status: json[ApiKey.status],
      message: json[ApiKey.message],
      user: UserModel.fromJson(json[ApiKey.user]),
    );
  }
}
