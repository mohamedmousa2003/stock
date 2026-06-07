import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stock_project/config/route_manager/routes.dart';

import '../../core/custom_widget/layout/layout_screen.dart';
import '../../features/auth/presention/pages/login/login_screen.dart';
import '../../features/auth/presention/pages/register/register_screen.dart';
import '../../features/favourite/pages/view_model/favourites/favourites_cubit.dart';
import '../../features/home/pages/widget/stock_item.dart';
import '../../features/profile/presentation/manager/change_password_cubit/change_password_cubit.dart';
import '../../features/profile/presentation/manager/update_profile/update_profile_cubit.dart';
import '../../features/profile/presentation/pages/change_password/change_password_screen.dart';
import '../../features/splash/splash_Screen.dart';
import '../di/di.dart';

class RouteGenerator {

  static Route<dynamic> getRoute(RouteSettings settings) {
    switch (settings.name) {

    /// Splash Screen
      case Routes.splashRoute:
        return CupertinoPageRoute(builder: (_) => const SplashScreen(),);

    /// Login Screen
      case Routes.loginRoute:
        return CupertinoPageRoute(builder: (_) => LoginScreen(),);


      case Routes.registerRoute:
        return CupertinoPageRoute(builder: (_) => RegisterScreen());

      case Routes.changePasswordScreen:
        return CupertinoPageRoute(builder: (_) => ChangePasswordScreen());

    // case Routes.forgetPasswordFlowRoute:
    //   return CupertinoPageRoute(
    //     builder: (_) => ForgetPasswordFlow(),
    //     settings: settings,
    //   );

      case Routes.homeRoute:
        return CupertinoPageRoute(
          builder: (_) =>
              MultiBlocProvider(
                providers: [
                  BlocProvider(
                    create: (_) => getIt<FavouritesCubit>(),
                  ),
                  BlocProvider(
                    create: (_) => getIt<UpdateProfileCubit>(),
                  ),
                ],
                child: const LayOutScreen(),
              ),
        );

      case Routes.stockItem:
        return CupertinoPageRoute(builder: (_) => StockItem(),);


      case Routes.changePasswordRoute:
        return CupertinoPageRoute(
          builder: (_) =>
              BlocProvider(
                create: (context) => getIt<ChangePasswordCubit>(),
                child: ChangePasswordScreen(),
              ),
        );
    /// Default (Unknown Route)
      default:
        return _errorRoute();
    }
  }


  static Route<dynamic> _errorRoute() {
    return CupertinoPageRoute(
      builder: (_) =>
      const Scaffold(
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
