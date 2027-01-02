import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';

class LetsInShield extends StatelessWidget {
  const LetsInShield({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80.r,
      height: 80.r,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28.r),
        border: Border.all(color: AppColors.border),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.gradientMint, AppColors.gradientBlue],
        ),
      ),
      child: Icon(Icons.verified_user, size: 38.r, color: AppColors.primary),
    );
  }
}
