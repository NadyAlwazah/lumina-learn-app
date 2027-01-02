import 'package:get/get.dart';
import 'package:lumina/view/splash/splash_controller/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashController());
  }
}
