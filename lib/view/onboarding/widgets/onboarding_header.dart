import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_icons.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/view/onboarding/on_boarding_constants.dart';
import 'package:lumina/view/onboarding/onboarding_controller/onboarding_controller.dart';

class OnBoardingHeader extends GetView<OnBoardingController> {
  const OnBoardingHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.defaultPaddingScreen.copyWith(top: 20.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(child: _buildBrand()),
          AppGap.w8,
          _buildSkip(),
        ],
      ),
    );
  }

  Widget _buildBrand() {
    return Container(
      padding: EdgeInsets.fromLTRB(8.r, 4.r, 12.r, 4.r),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(AppSize.radius9999),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 28.r,
            height: 28.r,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: AppGradients.buttonGradient,
            ),
            child: SvgPicture.asset(
              AppIcons.graduationCapSvg,
              width: 14.r,
              height: 14.r,
              colorFilter: const ColorFilter.mode(
                AppColors.white,
                BlendMode.srcIn,
              ),
            ),
          ),
          AppGap.w8,
          Flexible(
            child: Text(
              AppStrings.appName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Styles.textStyleAlata(color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkip() {
    return Material(
      color: AppColors.white.withValues(alpha: 0.9),
      shape: const StadiumBorder(side: BorderSide(color: AppColors.border)),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: controller.finish,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
          child: Text(
            OnBoardingConstants.skip,
            style: Styles.textStyleAlata(
              fontSize: 13,
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}
