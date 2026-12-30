import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/circle_icon.dart';
import 'package:lumina/models/instructor_model.dart';

class MentorAvatar extends StatelessWidget {
  const MentorAvatar({super.key, required this.instructor, this.onTap});

  final InstructorModel instructor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 70.w,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleIcon(
            circleSize: 64,
            backgroundColor: AppColors.gradientMint,
            onPressed: onTap,
            child: instructor.avatarUrl.isNotEmpty
                ? ClipOval(
                    child: Image.asset(
                      instructor.avatarUrl,
                      width: 64.w,
                      height: 64.h,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Icon(
                        Icons.person_outline,
                        color: AppColors.primary,
                        size: 26.sp,
                      ),
                    ),
                  )
                : Icon(
                    Icons.person_outline,
                    color: AppColors.primary,
                    size: AppSize.icon24,
                  ),
          ),

          AppGap.h4,

          Text(
            instructor.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: Styles.textStyleAlata(color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}
