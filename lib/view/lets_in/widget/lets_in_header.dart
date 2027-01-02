import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_icons.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/circle_icon.dart';
import 'package:lumina/view/lets_in/lets_in_controller/lets_in_controller.dart';

class LetsInHeader extends GetView<LetsInController> {
  const LetsInHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleIcon(
          borderColor: AppColors.border,
          onPressed: controller.back,
          child: Icon(Icons.arrow_back, size: 18.r),
        ),
        const Spacer(),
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
        AppGap.w4,
        Text(
          AppStrings.appName,
          style: Styles.textStyleAlata(color: AppColors.textPrimary),
        ),
      ],
    );
  }
}
