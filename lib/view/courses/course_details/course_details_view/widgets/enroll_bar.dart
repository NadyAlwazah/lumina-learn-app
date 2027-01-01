import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/widgets/custom_botton/custom_button.dart';

class EnrollBar extends StatelessWidget {
  const EnrollBar({super.key, required this.price, required this.onPressed, this.isLoading = false});

  final String price;
  final VoidCallback onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      child: SafeArea(
        top: false,
        child: CustomButton(
          text: '${AppStrings.enrollCourse} — $price',
          onPressed: onPressed,
          isLoading: isLoading,
          textAlign: TextAlign.start,
          textStyle: Styles.textStyleAlata(color: AppColors.white),
          padding: EdgeInsets.fromLTRB(24.w, 8.h, 8.w, 8.h),
          minHeight: 52,
          trailingAtEnd: true,
          trailing: Container(
            width: 36.r,
            height: 36.r,
            decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
            child: Icon(Icons.arrow_forward, color: AppColors.primary, size: AppSize.icon18),
          ),
        ),
      ),
    );
  }
}
