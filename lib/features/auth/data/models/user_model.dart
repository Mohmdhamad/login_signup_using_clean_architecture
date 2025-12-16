import '../../domain/entities/user_entity.dart';

import '../../../../core/database/api/end_ponits.dart';

class UserModel extends UserEntity {
  final String phone;

  final String nationalId;

  final String profileImage;

  final String gender;

  UserModel({
    required this.nationalId,
    required this.profileImage,
    required this.gender,
    required this.phone,
    required super.name,
    required super.email,
    required super.token,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json[ApiKey.name],
      email: json[ApiKey.email],
      phone: json[ApiKey.phone],
      nationalId: json[ApiKey.nationalId],
      gender: json[ApiKey.gender],
      profileImage: json[ApiKey.profileImage],
      token: json[ApiKey.token],
    );
  }
}
