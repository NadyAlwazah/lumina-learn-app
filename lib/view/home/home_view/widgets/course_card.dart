import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/models/course_model.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({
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
    final radius = BorderRadius.circular(AppSize.radius32);
    final gradient = AppGradients.courseGradientAt(index);

    return Material(
      color: Colors.transparent,
      borderRadius: radius,
      clipBehavior: Clip.antiAlias,
      child: Ink(
        decoration: BoxDecoration(gradient: gradient, borderRadius: radius),
        child: InkWell(
          onTap: onTap,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          borderRadius: radius,
          child: SizedBox(
            width: 230.w,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Course Image
                AspectRatio(
                  aspectRatio: 2,
                  child: Image.asset(
                    course.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      color: Colors.grey.shade200,
                      child: const Icon(Icons.image_not_supported_outlined),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                          IconButton(
                            onPressed: onBookmarkTap,
                            icon: Icon(
                              course.isBookmarked
                                  ? Icons.bookmark
                                  : Icons.bookmark_border,
                              color: AppColors.primary,
                              size: 20.sp,
                            ),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            style: IconButton.styleFrom(
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                          ),
                        ],
                      ),

                      Text(
                        course.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Styles.textStyleAlata(
                          color: AppColors.textPrimary,
                          fontSize: 16,
                        ),
                      ),

                      AppGap.h12,

                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerStart,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '\$${course.price.toStringAsFixed(0)}',
                              style: Styles.textStyleSplineSansMonoNumbers(
                                fontSize: 13,
                                color: AppColors.primary,
                              ),
                            ),
                            AppGap.w8,
                            Text(
                              AppStrings.separator,
                              style: Styles.textStyleAlata(fontSize: 16),
                            ),
                            AppGap.w8,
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
                            AppGap.w8,
                            Text(
                              AppStrings.separator,
                              style: Styles.textStyleAlata(fontSize: 16),
                            ),
                            AppGap.w8,
                            Text(
                              '${course.studentsCount} ${AppStrings.std}',
                              style: Styles.textStyleSplineSansMonoNumbers(
                                fontSize: 13,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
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
