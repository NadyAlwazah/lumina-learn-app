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
        decoration: const BoxDecoration(
          gradient: AppGradients.darkBackgroundGradient,
        ),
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
                      AppGap.h12,
                      Text(
                        AppStrings.appName,
                        style: Styles.textStylePlayfair(color: AppColors.white)
                            .copyWith(
                              fontSize: 34.sp,
                              fontVariations: const [
                                FontVariation('wght', 700),
                                FontVariation('opsz', 34),
                                FontVariation('wdth', 100),
                              ],
                            ),
                      ),
                      AppGap.h4,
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
