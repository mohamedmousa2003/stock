import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:stock_project/config/route_manager/routes.dart';
import '../../features/auth/presentation/pages/login/login_screen.dart';
import '../../features/pages/view/layout/layout_screen.dart';
import '../../features/pages/view/splash/splash_Screen.dart';

class RouteGenerator {

  static Route<dynamic> getRoute(RouteSettings settings) {
    switch (settings.name) {

      /// Splash Screen
      case Routes.splashRoute:
        return CupertinoPageRoute(builder: (_) => const SplashScreen(),);

     /// Login Screen
      case Routes.loginRoute:
        return CupertinoPageRoute(builder: (_) => LoginScreen(),);
        case Routes.homeRoute:
        return CupertinoPageRoute(builder: (_) => LayOutScreen(),);


    /// Default (Unknown Route)
      default:
        return _errorRoute();
    }

  }


  static Route<dynamic> _errorRoute() {
    return CupertinoPageRoute(
      builder: (_) => const Scaffold(
        body: Center(
          child: Text(
            'Page Not Found',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
