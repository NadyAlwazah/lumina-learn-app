import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_icons.dart';
import 'package:lumina/core/widgets/circle_icon.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleIcon(
      circleSize: 144,
      backgroundColor: AppColors.white.withValues(alpha: 0.18),
      borderColor: AppColors.white.withValues(alpha: 0.3),
      child: CircleIcon(
        circleSize: 118,
        child: SvgPicture.asset(
          AppIcons.graduationCapSvg,
          width: 36.r,
          height: 36.r,
          colorFilter: const ColorFilter.mode(
            AppColors.primary,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
