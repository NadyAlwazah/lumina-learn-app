import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/view/splash/splash_controller/splash_controller.dart';
import 'package:lumina/view/splash/widgets/splash_badge.dart';
import 'package:lumina/view/splash/widgets/splash_loader.dart';
import 'package:lumina/view/splash/widgets/splash_logo.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppGradients.splashGradient),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: AppPadding.defaultPaddingScreen.copyWith(
                    top: 60.h,
                    bottom: 50.h,
                  ),
                  child: Column(
                    children: [
                      const SplashBadge(),
                      const Spacer(),
                      const SplashLogo(),
                      AppGap.h24,
                      Text(
                        AppStrings.appName,
                        style: Styles.textStylePlayfairNumbers(
                          fontSize: 33.sp,
                          color: AppColors.white,
                          letterSpacing: -0.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      AppGap.h12,
                      Text(
                        AppStrings.splashSubtitle,
                        textAlign: TextAlign.center,
                        style: Styles.textStyleAlata(
                          color: AppColors.gradientMint,
                        ),
                      ),
                      const Spacer(),
                      SplashLoader(progress: controller.progress),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
