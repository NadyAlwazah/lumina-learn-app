import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';

class SplashLoader extends StatelessWidget {
  const SplashLoader({super.key, required this.progress});

  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 128.w,
          child: AnimatedBuilder(
            animation: progress,
            builder: (_, _) => LinearProgressIndicator(
              value: progress.value,
              minHeight: 6.h,
              color: AppColors.white,
              backgroundColor: AppColors.white.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(AppSize.radius9999),
            ),
          ),
        ),
        AppGap.h12,
        Text(
          AppStrings.learnFromHome,
          style: Styles.textStyleAlata(
            fontSize: 11.sp,
            color: AppColors.white,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }
}
