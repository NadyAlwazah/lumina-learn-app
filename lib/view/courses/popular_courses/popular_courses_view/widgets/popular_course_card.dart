import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/models/course_model.dart';

class PopularCourseCard extends StatelessWidget {
  const PopularCourseCard({
    super.key,
    required this.course,
    required this.index,
    this.onTap,
    this.onBookmarkTap,
  });

  final CourseModel course;
  final int index;
  final VoidCallback? onTap;
  final VoidCallback? onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    final gradient = AppGradients.courseGradientAt(index);

    final radius = BorderRadius.circular(AppSize.radius32);

    return Material(
      color: Colors.transparent,
      borderRadius: radius,
      child: Ink(
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: radius,
          border: Border.all(color: AppColors.border, width: 0.8),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: EdgeInsets.all(AppSize.s12),
            child: Row(
              children: [
                // Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(28.r),
                  child: SizedBox(
                    width: 96.w,
                    height: 96.h,
                    child: course.imageUrl.isNotEmpty
                        ? Image.asset(
                            course.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => Container(
                              color: Colors.grey.shade200,
                              child: const Icon(
                                Icons.image_not_supported_outlined,
                              ),
                            ),
                          )
                        : Container(
                            color: Colors.white,
                            child: const Icon(Icons.menu_book),
                          ),
                  ),
                ),

                AppGap.w12,

                // Information
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Category + Bookmark
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              course.category,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Styles.textStyleAlata(
                                color: AppColors.primary,
                              ),
                            ),
                          ),

                          InkWell(
                            onTap: onBookmarkTap,
                            child: Padding(
                              padding: EdgeInsets.all(AppSize.s4),
                              child: Icon(
                                course.isBookmarked
                                    ? Icons.bookmark
                                    : Icons.bookmark_border,
                                color: AppColors.primary,
                                size: AppSize.icon18,
                              ),
                            ),
                          ),
                        ],
                      ),

                      AppGap.h4,

                      // Title
                      Text(
                        course.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Styles.textStyleAlata(
                          color: AppColors.textPrimary,
                          fontSize: 16,
                        ),
                      ),

                      AppGap.h4,

                      // Prices
                      Row(
                        children: [
                          Text(
                            '\$${course.price.toStringAsFixed(0)}',
                            style: Styles.textStyleSplineSansMonoNumbers(
                              fontSize: 13,
                              color: AppColors.primary,
                            ),
                          ),

                          if (course.oldPrice != null) ...[
                            AppGap.w8,
                            Text(
                              '\$${course.oldPrice!.toStringAsFixed(0)}',
                              style:
                                  Styles.textStyleSplineSansMonoNumbers(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ).copyWith(
                                    decoration: TextDecoration.lineThrough,
                                  ),
                            ),
                          ],
                        ],
                      ),

                      AppGap.h8,

                      // Rating + Students
                      Row(
                        children: [
                          Icon(
                            Icons.star,
                            color: AppColors.ratingColor,
                            size: AppSize.icon12,
                          ),

                          AppGap.w4,

                          Text(
                            course.rating.toStringAsFixed(1),
                            style: Styles.textStyleAlata(),
                          ),

                          AppGap.w12,

                          Container(
                            width: 1.w,
                            height: 16.h,
                            color: AppColors.textPrimary,
                          ),

                          AppGap.w12,

                          Expanded(
                            child: Text(
                              '${course.studentsCount} ${AppStrings.std}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Styles.textStyleSplineSansMonoNumbers(
                                fontSize: 13,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
