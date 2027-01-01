import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/circle_icon.dart';

enum RecoveryMethod { email, sms }

class RecoveryMethodCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isEmail;

  const RecoveryMethodCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    this.isEmail = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color iconColor = isEmail ? AppColors.primary : AppColors.secondary;

    final Color iconBackground = isEmail
        ? const Color(0xFFDDF8EB)
        : const Color(0xFFE2F1FA);

    return Container(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24.r),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.border,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              CircleIcon(
                circleSize: 48,
                backgroundColor: iconBackground,
                borderColor: isEmail
                    ? const Color(0xFF9AD9BD)
                    : AppColors.border,
                iconColor: iconColor,
                child: Icon(icon, size: 20.sp),
              ),

              SizedBox(width: 14.w),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Styles.textStyleAlata(fontSize: 12)),

                    SizedBox(height: 4.h),

                    Text(
                      value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Styles.textStyleAlata(
                        fontSize: 14,
                        color: AppColors.textPrimary,
                      ).copyWith(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
