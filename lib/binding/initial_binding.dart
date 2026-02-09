import 'package:assement_task/controller/auth_controller.dart';
import 'package:assement_task/controller/theme_controller.dart';
import 'package:get/get.dart';

class InitialBinding implements Bindings {
  @override
  Future<void> dependencies() async {
    Get.put(AuthController());
    Get.put(ThemeController());
  }
}
