import 'package:login_signup_using_clean_architecture/core/errors/failure.dart';

import '../../domain/entities/user_entity.dart';

sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class LogoutState extends AuthState {}

final class LoginSuccess extends AuthState {
  final UserEntity user;
  LoginSuccess({required this.user});
}
final class SignupSuccess extends AuthState {
  final UserEntity user;
  SignupSuccess({required this.user});
}
final class AuthFailure extends AuthState {
  final Failure failure;

  AuthFailure({required this.failure});
}
