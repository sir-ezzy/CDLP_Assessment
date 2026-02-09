import 'package:assement_task/screens/dashboard_screen.dart';
import 'package:assement_task/screens/login_screen.dart';
import 'package:assement_task/screens/splash_screen.dart';
import 'package:assement_task/screens/task_form_screen.dart';
import 'package:get/get.dart';

class AppRoutes {
  static const String splashPage = '/splash';
  static const String dashboardPage = '/dashboardPage';
  static const String loginPage = '/loginPage';
  static const String taskformPage = '/taskformPage';

  static List<GetPage> pages = [
    GetPage(name: splashPage, page: () => SplashScreen()),
    GetPage(name: dashboardPage, page: () => DashboardScreen()),
    GetPage(name: loginPage, page: () => LoginScreen()),
    GetPage(name: taskformPage, page: () => TaskFormScreen()),

    // GetPage(
    //   name: appNavPage,
    //   page: () => NavScreen(),
    //   binding: ProductBinding(),
    // ),
  ];
}
