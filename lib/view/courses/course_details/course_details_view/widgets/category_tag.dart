import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/styles.dart';

class CategoryTag extends StatelessWidget {
  const CategoryTag({
    super.key,
    required this.label,
    this.textColor = AppColors.primary,
    this.backgroundColor,
  });

  final String label;
  final Color textColor;

  
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSize.s12, vertical: 3.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        gradient: backgroundColor == null ? AppGradients.tagGradient : null,
        borderRadius: BorderRadius.circular(AppSize.radius9999),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Styles.textStyleAlata(fontSize: 12, color: textColor),
      ),
    );
  }
}
