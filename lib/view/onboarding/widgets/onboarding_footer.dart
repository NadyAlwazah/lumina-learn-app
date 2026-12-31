import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/widgets/custom_botton/custom_button.dart';
import 'package:lumina/view/onboarding/on_boarding_constants.dart';
import 'package:lumina/view/onboarding/onboarding_controller/onboarding_controller.dart';

class OnBoardingFooter extends GetView<OnBoardingController> {
  const OnBoardingFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.defaultPaddingScreen.copyWith(bottom: 24.h),
      child: Obx(
        () => Row(
          children: [
            ...List.generate(controller.pages.length, _buildDot),
            AppGap.w16,
            Expanded(
              child: Align(
                alignment: Alignment.centerRight,
                heightFactor: 1,
                child: CustomButton(
                  text: controller.isLastPage
                      ? OnBoardingConstants.getStarted
                      : OnBoardingConstants.next,
                  onPressed: controller.next,
                  isExpanded: false,
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 10.h,
                  ),
                  trailing: const Icon(Icons.arrow_forward),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDot(int index) {
    final isActive = controller.currentIndex.value == index;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: EdgeInsets.only(right: 8.w),
      width: isActive ? 32.w : 8.w,
      height: 8.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSize.radius9999),
        color: isActive ? null : AppColors.border,
        gradient: isActive ? AppGradients.buttonGradient : null,
      ),
    );
  }
}
