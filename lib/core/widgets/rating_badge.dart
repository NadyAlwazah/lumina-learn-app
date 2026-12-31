import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/constants/app_gap.dart';

class RatingBadge extends StatelessWidget {
  const RatingBadge({
    super.key,
    required this.rating,
    this.color = AppColors.ratingColor,
    this.backgroundColor = AppColors.ratingBackgroundColor,
    this.textColor = AppColors.textPrimary,
  });

  final double rating;
  final Color color, backgroundColor, textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSize.s8, vertical: 3.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppSize.radius9999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, color: color, size: AppSize.icon14),
          AppGap.w4,
          Text(
            rating.toStringAsFixed(1),
            style: Styles.textStyleSplineSansMonoNumbers(color: textColor),
          ),
        ],
      ),
    );
  }
}
