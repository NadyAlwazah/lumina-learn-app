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
    this.backgroundColor,
    this.textColor = AppColors.textPrimary,
    this.textStyle,
    this.starSize,
  });

  final double rating;
  final Color color, textColor;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final double? starSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSize.s8, vertical: 3.h),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.ratingBackgroundColor,  
        borderRadius: backgroundColor != null
            ? BorderRadius.circular(AppSize.radius9999)
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, color: color, size: starSize ?? AppSize.icon14),
          AppGap.w4,
          Text(
            rating.toStringAsFixed(1),
            style: textStyle ?? Styles.textStyleSplineSansMonoNumbers(color: textColor),
          ),
        ],
      ),
    );
  }
}
