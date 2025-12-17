import '../../../../core/database/api/end_ponits.dart';

class SignupModel {
  final String name;
  final String email;
  final String password;
  final String phone;
  final String nationalId;
  final String profileImage;
  final String gender;

  SignupModel({
    required this.name,
    required this.email,
    required this.password,
    this.profileImage = ApiKey.testProfileImage,
    // Change here after every register.
    this.phone = '01288998887',
    this.nationalId = '30001141784567',
    this.gender = 'male',
  });
}
