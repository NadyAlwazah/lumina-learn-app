import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_strings.dart';

/// السطر الموجود فوق التابات: الدروس، الساعات، السعر.
class CourseStatsRow extends StatelessWidget {
  const CourseStatsRow({
    super.key,
    required this.lessonsCount,
    required this.hours,
    required this.price,
  });

  final int lessonsCount, hours;
  final String price;

  Widget _stat(IconData icon, Color color, String text) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: AppSize.icon16, color: color),
      AppGap.w4,
      Text(
        text,
        style: Styles.textStyleSplineSansMonoNumbers(
          color: AppColors.textSecondary,
        ),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _stat(Icons.videocam_outlined, AppColors.secondary, '$lessonsCount ${AppStrings.lessons}'),
        AppGap.w12,
        _stat(Icons.access_time, AppColors.primary, '$hours ${AppStrings.hours}'),
        const Spacer(),
        Text(price, style: Styles.textStylePlayfairNumbers(color: AppColors.primary)),
      ],
    );
  }
}
