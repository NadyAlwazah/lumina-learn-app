import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/custom_botton/custom_button.dart';
import 'package:lumina/view/lets_in/lets_in_controller/lets_in_controller.dart';
import 'package:lumina/view/lets_in/widget/lets_in_divider.dart';
import 'package:lumina/view/lets_in/widget/lets_in_shield.dart';
import 'package:lumina/view/lets_in/widget/lets_in_social_button.dart';

class LetsInContent extends GetView<LetsInController> {
  const LetsInContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const LetsInShield(),
        AppGap.h24,
        Text(
          AppStrings.letsInTitle,
          textAlign: TextAlign.center,
          style: Styles.textStylePlayfair(height: 1.25).copyWith(
            fontSize: 24.sp,
            fontVariations: const [
              FontVariation('wght', 700),
              FontVariation('opsz', 24),
              FontVariation('wdth', 100),
            ],
          ),
        ),
        AppGap.h(26),
        LetsInSocialButton(
          text: AppStrings.continueWithGoogle,
          icon: Text(
            'G',
            style: Styles.textStyleAlata(color: AppColors.primary),
          ),
          onPressed: controller.continueWithGoogle,
        ),
        AppGap.h12,
        LetsInSocialButton(
          text: AppStrings.continueWithApple,
          icon: Icon(
            Icons.phone_iphone,
            size: 16.r,
            color: AppColors.textPrimary,
          ),
          onPressed: controller.continueWithApple,
        ),
        AppGap.h(22),
        const LetsInDivider(),
        AppGap.h(22),
        CustomButton(
          text: AppStrings.signInWithAccount,
          onPressed: controller.signIn,
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          trailing: const Icon(Icons.arrow_forward),
        ),
      ],
    );
  }
}
