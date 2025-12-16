import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/service_loacator/service_loacator.dart';
import '../../domain/use_cases/login_use_case.dart';
import '../../domain/use_cases/logout_use_case.dart';

import '../../domain/use_cases/register_use_case.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase = getIt<LoginUseCase>();
  final RegisterUseCase registerUseCase = getIt<RegisterUseCase>();
  final LogoutUseCase logoutUseCase = getIt<LogoutUseCase>();

  AuthCubit() : super(AuthInitial());

  void login({required String email, required String password}) async {
    emit(AuthLoading());
    final result = await loginUseCase.call(email: email, password: password);
    result.fold((errorMessage) => emit(AuthFailure(message: errorMessage)), (
      user,
    ) async {
      await loginUseCase.saveToken(user.token);
      emit(AuthSuccess(user: user));
    });
  }

  void register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());

    final result = await registerUseCase.register(
      name: name,
      email: email,
      password: password,
    );

    result.fold((errorMessage) => emit(AuthFailure(message: errorMessage)), (
      user,
    ) async {
      await registerUseCase.saveToken(user.token);
      emit(AuthSuccess(user: user));
    });
  }

  void logout() async {
    logoutUseCase.logout();
    emit(LogoutState());
  }
}
