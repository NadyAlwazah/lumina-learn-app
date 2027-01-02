import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/custom_image.dart';
import 'package:lumina/view/courses/courses_view/courses_model/courses_model.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({super.key, required this.course, this.onTap});

  final CourseModel course;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(28.r),
        child: Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: course.cardGradient,
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(28.r),
            border: Border.all(color: AppColors.border, width: 1),
          ),
          child: Row(
            children: [
              _buildCourseImage(),

              SizedBox(width: 12.w),

              Expanded(child: _buildCourseInfo()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCourseImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(23.r),
      child: CustomImage(course.image, width: 94.w, height: 94.w),
    );
  }

  Widget _buildCourseInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildCategory(),

        SizedBox(height: 5.h),

        Text(
          course.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Styles.textStyleAlata(
            fontSize: 15,
            color: AppColors.textPrimary,
          ).copyWith(fontWeight: FontWeight.w600),
        ),

        SizedBox(height: 4.h),

        _buildCourseMetadata(),

        SizedBox(height: 9.h),

        _buildProgress(),
      ],
    );
  }

  Widget _buildCategory() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: course.categoryBackground,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        course.category,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Styles.textStyleAlata(fontSize: 10, color: course.categoryColor),
      ),
    );
  }

  Widget _buildCourseMetadata() {
    return Row(
      children: [
        Icon(Icons.star, size: 13.sp, color: AppColors.ratingColor),

        SizedBox(width: 4.w),

        Text(
          course.rating.toStringAsFixed(1),
          style: Styles.textStyleAlata(
            fontSize: 11,
            color: AppColors.textPrimary,
          ),
        ),

        SizedBox(width: 7.w),

        Text(
          course.duration,
          style: Styles.textStyleAlata(
            fontSize: 10,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildProgress() {
    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20.r),
            child: LinearProgressIndicator(
              value: course.progress,
              minHeight: 8.h,
              backgroundColor: AppColors.white,
              valueColor: AlwaysStoppedAnimation<Color>(course.progressColor),
            ),
          ),
        ),

        SizedBox(width: 8.w),

        Text(
          '${course.completedLessons}/${course.totalLessons}',
          style: Styles.textStyleAlata(
            fontSize: 11,
            color: AppColors.textPrimary,
          ).copyWith(fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
