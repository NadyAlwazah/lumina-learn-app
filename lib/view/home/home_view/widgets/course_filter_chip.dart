import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/custom_botton/custom_button.dart';

class CourseFilterChip extends StatelessWidget {
  const CourseFilterChip({
    super.key,
    required this.label,
    required this.isSelected,
    this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      text: label,
      onPressed: onTap,
      isExpanded: false,
      minHeight: 30,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
      backgroundColor: !isSelected ? AppColors.textFieldColor : null,
      borderColor: AppColors.border,
      textStyle: Styles.textStyleAlata(
        color: isSelected ? AppColors.white : AppColors.textPrimary,
      ),
    );
  }
}
