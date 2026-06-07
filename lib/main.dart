import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stock_project/config/route_manager/route_generator.dart';
import 'package:stock_project/config/route_manager/routes.dart';

import 'config/di/di.dart';
import 'core/helpers/custom_bloc_observer.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  Bloc.observer = CustomBlocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
      builder: (context, asyncSnapshot) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.appTheme,
          title: 'Stock App',
          initialRoute: Routes.splashRoute,
          onGenerateRoute: RouteGenerator.getRoute,

        );
      }
    );
  }
}


///? mohamed@gmail.com
///? Mohamed@123
/// 4242 4242 4242 4242
