import 'package:assement_task/binding/initial_binding.dart';
import 'package:assement_task/controller/theme_controller.dart';
import 'package:assement_task/services/constants.dart';
import 'package:assement_task/services/local_storage.dart';
import 'package:assement_task/utils/app_routes.dart';
import 'package:assement_task/utils/colors.dart';
import 'package:assement_task/utils/theme.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalStorage().init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final themeController = Get.put(ThemeController());
    return ScreenUtilInit(
      useInheritedMediaQuery: true,
      builder: (context, child) => GetMaterialApp(
        builder: BotToastInit(),
        title: "Assessment Task",
        color: AppColor.white,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeController.themeMode,
        navigatorObservers: [BotToastNavigatorObserver(), routeObserver],
        debugShowCheckedModeBanner: false,
        defaultTransition: Transition.fadeIn,
        initialBinding: InitialBinding(),
        getPages: AppRoutes.pages,
        initialRoute: AppRoutes.splashPage,
      ),
      designSize: const Size(375, 812),
    );
  }
}
