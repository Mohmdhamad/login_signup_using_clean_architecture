import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_signup_using_clean_architecture/features/auth/data/models/signup_model.dart';

import '../../../../../core/routes/routes.dart';
import '../../view_model/auth_cubit.dart';
import '../../view_model/auth_state.dart';
import 'custom_button.dart';

class RegisterButton extends StatelessWidget {
  const RegisterButton({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.nameController,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController nameController;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.failure.errMessage)));
        } else if (state is SignupSuccess) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Register Success')));
          Navigator.pushReplacementNamed(context, Routes.homeScreenRoute);
        }
      },
      builder: (context, state) {
        return CustomButton(
          text: 'Sign Up',
          isLoading: state is AuthLoading,
          onPressed: () {
            if (!formKey.currentState!.validate()) return;

            context.read<AuthCubit>().register(
              signupModel: SignupModel(
                name: nameController.text,
                email: emailController.text,
                password: passwordController.text,
              ),
            );
          },
        );
      },
    );
  }
}
