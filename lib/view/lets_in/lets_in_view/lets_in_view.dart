import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/custom_botton/custom_button.dart';
import 'package:lumina/view/lets_in/widget/lets_in_footer.dart';
import 'package:lumina/view/lets_in/widget/lets_in_social_button.dart';
import 'package:lumina/view/lets_in/widget/lets_in_header.dart';
import 'package:lumina/view/lets_in/widget/lets_in_divider.dart';
import 'package:lumina/view/lets_in/lets_in_controller/lets_in_controller.dart';

class LetsInView extends GetView<LetsInController> {
  const LetsInView({super.key});

  @override
  Widget build(BuildContext context) {
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.2,
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(-1.67, -0.33),
              end: Alignment(1.67, 0.33),
              colors: [
                AppColors.gradientMint,
                AppColors.white,
                AppColors.gradientBlue,
              ],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: AppPadding.defaultPaddingScreen.copyWith(
                top: 20.h,
                bottom: 40.h,
              ),
              child: Column(
                children: [
                  const LetsInHeader(),
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(child: _buildContent()),
                    ),
                  ),
                  const LetsInFooter(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildShield(),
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

  Widget _buildShield() {
    return Container(
      width: 80.r,
      height: 80.r,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28.r),
        border: Border.all(color: AppColors.border),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.gradientMint, AppColors.gradientBlue],
        ),
      ),
      child: Icon(Icons.verified_user, size: 38.r, color: AppColors.primary),
    );
  }
}
