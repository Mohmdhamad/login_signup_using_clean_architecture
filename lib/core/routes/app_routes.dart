import 'package:flutter/material.dart';

import '../../features/auth/presentation/view/screens/login_screen.dart';
import '../../features/auth/presentation/view/screens/register_screen.dart';
import '../../features/home/home_screen.dart';
import 'routes.dart';

class AppRoutes {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.loginScreenRoute:
        return MaterialPageRoute(builder: (context) => LoginScreen());
      case Routes.registerScreenRoute:
        return MaterialPageRoute(builder: (context) => RegisterScreen());
      case Routes.homeScreenRoute:
        return MaterialPageRoute(builder: (context) => const HomeScreen());
    }
    return null;
  }
}
