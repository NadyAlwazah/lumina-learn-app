import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:lumina/core/routes/app_routes.dart';

class LetsInController extends GetxController {
  void back() {
    final navigator = Navigator.of(Get.context!);
    if (navigator.canPop()) {
      navigator.pop();
    } else {
      Get.offAllNamed(AppRoutes.kOnBoarding);
    }
  }

  void continueWithGoogle() {}
  void continueWithApple() {}

  void signIn() => Get.toNamed(AppRoutes.kSignin);
  void signUp() => Get.toNamed(AppRoutes.kSignup);
}
