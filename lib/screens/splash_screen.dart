import 'package:assement_task/controller/auth_controller.dart';
import 'package:assement_task/services/constants.dart' as AppConstants;
import 'package:assement_task/utils/app_routes.dart';
import 'package:assement_task/utils/colors.dart';
import 'package:assement_task/utils/size_config.dart';
import 'package:assement_task/utils/size_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      backgroundColor: AppColor.white,
      body: Center(
        child: Text(
          AppConstants.appName,
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
            color: AppColor.primary,
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      final authController = Get.find<AuthController>();
      if (authController.isAuthenticated) {
        Get.offAllNamed(AppRoutes.dashboardPage);
      } else {
        Get.offAllNamed(AppRoutes.loginPage);
      }
    });
  }
}
