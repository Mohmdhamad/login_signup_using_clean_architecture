import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_signup_using_clean_architecture/core/database/cache/cache_helper.dart';
import 'package:login_signup_using_clean_architecture/core/service_loacator/service_loacator.dart';
import 'package:login_signup_using_clean_architecture/features/auth/data/data_sources/auth_local_data_source.dart';
import 'package:login_signup_using_clean_architecture/features/auth/presentation/view_model/auth_cubit.dart';

import 'core/routes/app_routes.dart';
import 'core/routes/routes.dart';
import 'core/utils/app_colors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupConfig();
  await getIt<CacheHelper>().init();
  final String? token = getIt<AuthLocalDataSource>().getToken();
  runApp(
    BlocProvider(
      create: (context) => AuthCubit(),
      child: MyApp(isLoggedIn: token != null),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.isLoggedIn});

  final bool isLoggedIn;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: AppColors.background),
      onGenerateRoute: AppRoutes().generateRoute,
      initialRoute: isLoggedIn
          ? Routes.homeScreenRoute
          : Routes.loginScreenRoute,
    );
  }
}
