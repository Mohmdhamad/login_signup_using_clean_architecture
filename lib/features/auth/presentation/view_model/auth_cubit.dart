import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/service_loacator/service_loacator.dart';
import '../../data/models/signup_model.dart';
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
    final result = await loginUseCase.login(email: email, password: password);
    result.fold((errorMessage) => emit(AuthFailure(failure: errorMessage)), (
      user,
    ) async {
      await loginUseCase.saveToken(user.token);
      emit(LoginSuccess(user: user));
    });
  }

  void register({required SignupModel signupModel}) async {
    emit(AuthLoading());

    final result = await registerUseCase.register(signupModel: signupModel);

    result.fold((errorMessage) => emit(AuthFailure(failure: errorMessage)), (
      user,
    ) async {
      await registerUseCase.saveToken(user.token);
      emit(SignupSuccess(user: user));
    });
  }

  void logout() async {
    logoutUseCase.logout();
    emit(LogoutState());
  }
}
