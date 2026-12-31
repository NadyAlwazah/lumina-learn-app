import 'package:get/get.dart';
import 'package:lumina/view/onboarding/onboarding_controller/onboarding_controller.dart';

class OnBoardingBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(OnBoardingController());
  }
}
