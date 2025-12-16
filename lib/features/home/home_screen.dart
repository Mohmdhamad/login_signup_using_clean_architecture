import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/routes/routes.dart';
import '../auth/presentation/view_model/auth_cubit.dart';
import '../auth/presentation/view/widgets/custom_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: true,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const Text(
              'Welcome',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: CustomButton(
                text: 'Logout',
                onPressed: () {
                  BlocProvider.of<AuthCubit>(context).logout();
                  Navigator.pushReplacementNamed(
                    context,
                    Routes.loginScreenRoute,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
