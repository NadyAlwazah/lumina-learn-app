import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/view/onboarding/onboarding_models/onboarding_model.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({super.key, required this.model});

  final OnBoardingModel model;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 580.h,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                model.image,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ],
          ),
        ),
        SafeArea(
          child: Padding(
            padding: AppPadding.defaultPaddingScreen.copyWith(
              top: 58.h,
              bottom: 98.h,
            ),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      model.title,
                      textAlign: TextAlign.center,
                      style:
                          Styles.textStylePlayfair(
                            height: 34 / 28, // Line height
                            letterSpacing: -0.35, // Letter spacing
                          ).copyWith(
                            fontSize: 28.sp, // Size
                            fontVariations: const [
                              FontVariation('wght', 700), // Weight
                              FontVariation('opsz', 28),
                              FontVariation('wdth', 100), // Optical size
                            ],
                          ),
                    ),
                    AppGap.h12,
                    Text(
                      model.subtitle,
                      textAlign: TextAlign.center,
                      style: Styles.textStyleAlata(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
