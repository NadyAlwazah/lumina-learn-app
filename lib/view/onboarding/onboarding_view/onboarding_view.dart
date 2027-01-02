import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/view/onboarding/onboarding_controller/onboarding_controller.dart';
import 'package:lumina/view/onboarding/widgets/onboarding_footer.dart';
import 'package:lumina/view/onboarding/widgets/onboarding_header.dart';
import 'package:lumina/view/onboarding/widgets/onboarding_page.dart';

class OnBoardingView extends GetView<OnBoardingController> {
  const OnBoardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.2,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Stack(
          children: [
            PageView.builder(
              controller: controller.pageController,
              onPageChanged: controller.onPageChanged,
              itemCount: controller.pages.length,
              itemBuilder: (_, index) =>
                  OnBoardingPage(model: controller.pages[index]),
            ),
            const Align(
              alignment: Alignment.topCenter,
              child: SafeArea(child: OnBoardingHeader()),
            ),
            const Align(
              alignment: Alignment.bottomCenter,
              child: SafeArea(child: OnBoardingFooter()),
            ),
          ],
        ),
      ),
    );
  }
}
