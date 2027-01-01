import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/widgets/app_image.dart';
import 'package:lumina/core/widgets/app_segmented_tab_bar/circle_icon_button.dart';


class InstructorCard extends StatelessWidget {
  const InstructorCard({
    super.key,
    required this.image,
    required this.name,
    required this.subtitle,
    this.onTap,
    this.onMessage,
    this.backgroundColor = AppColors.white,
  });

  final String image, name, subtitle;
  final VoidCallback? onTap;

  
  final VoidCallback? onMessage;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSize.radius30);

    return Material(
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(AppSize.s12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppSize.radius14),
                child: AppImage(image, width: 56.r, height: 56.r),
              ),
              AppGap.w12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: Styles.textStyleAlata(fontSize: 16, color: AppColors.textPrimary)),
                    Text(subtitle, style: Styles.textStyleAlata(fontSize: 12)),
                  ],
                ),
              ),
              if (onMessage != null) ...[
                AppGap.w8,
                CircleIconButton(
                  icon: Icons.chat_bubble_outline,
                  backgroundColor: AppColors.gradientMint,
                  iconColor: AppColors.primary,
                  onTap: onMessage,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
