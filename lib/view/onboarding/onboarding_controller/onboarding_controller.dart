import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_images.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/routes/app_routes.dart';
import 'package:lumina/view/onboarding/onboarding_models/onboarding_model.dart';

class OnBoardingController extends GetxController {
  final pageController = PageController();
  final currentIndex = 0.obs;
  final List<OnBoardingModel> pages = const [
    OnBoardingModel(
      image: AppImages.onlineLearning,
      title: AppStrings.onlineLearningTitle,
      subtitle: AppStrings.onlineLearningSubtitle,
    ),
    OnBoardingModel(
      image: AppImages.learnAnytime,
      title: AppStrings.learnAnytimeTitle,
      subtitle: AppStrings.learnAnytimeSubtitle,
    ),
    OnBoardingModel(
      image: AppImages.certificate,
      title: AppStrings.certificateTitle,
      subtitle: AppStrings.certificateSubtitle,
    ),
  ];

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
