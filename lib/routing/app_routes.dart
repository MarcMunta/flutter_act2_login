import 'package:flutter/material.dart';

import '../screens/city_list_screen.dart';
import '../screens/login_screen.dart';
import '../screens/splash_screen.dart';
import 'routes.dart';

Map<String, WidgetBuilder> get appRoutes {
  return {
    Routes.splash: (context) => const SplashScreen(),
    Routes.login: (context) => const LoginScreen(),
    Routes.home: (context) {
      final args = ModalRoute.of(context)?.settings.arguments;
      final username = args is String && args.trim().isNotEmpty
          ? args
          : 'Invitado';

      return CityListScreen(username: username);
    },
  };
}
