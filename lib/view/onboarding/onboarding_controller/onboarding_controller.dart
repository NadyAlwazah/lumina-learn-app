import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:lumina/core/routes/app_routes.dart';
import 'package:lumina/view/onboarding/on_boarding_constants.dart';
import 'package:lumina/view/onboarding/onboarding_models/onboarding_model.dart';

class OnBoardingController extends GetxController {
  final pageController = PageController();
  final currentIndex = 0.obs;
  final List<OnBoardingModel> pages = OnBoardingConstants.pages;

  bool get isLastPage => currentIndex.value == pages.length - 1;

  void onPageChanged(int index) => currentIndex.value = index;

  void next() {
    if (isLastPage) {
      finish();
      return;
    }
    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void finish() => Get.offAllNamed(AppRoutes.kBottomBar);

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
