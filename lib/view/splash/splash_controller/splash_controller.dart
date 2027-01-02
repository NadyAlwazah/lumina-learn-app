import 'package:flutter/animation.dart';
import 'package:get/get.dart';
import 'package:lumina/core/routes/app_routes.dart';

class SplashController extends GetxController
    with GetSingleTickerProviderStateMixin {
  static const _duration = Duration(seconds: 3);

  late final AnimationController progress;

  @override
  void onInit() {
    super.onInit();
    progress = AnimationController(vsync: this, duration: _duration);
  }

  @override
  void onReady() {
    super.onReady();
    progress.forward().then((_) => Get.offAllNamed(AppRoutes.kOnBoarding));
  }

  @override
  void onClose() {
    progress.dispose();
    super.onClose();
  }
}
