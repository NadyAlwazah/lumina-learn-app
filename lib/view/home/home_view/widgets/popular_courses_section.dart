import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/models/course_model.dart';
import 'package:lumina/view/home/home_view/widgets/course_filter_list.dart';
import 'package:lumina/view/home/home_view/widgets/section_header.dart';

import 'course_card.dart';

class PopularCoursesSection extends StatelessWidget {
  const PopularCoursesSection({
    super.key,
    required this.courses,
    required this.categories,
    required this.selectedCategory,
    this.onCategorySelected,
    this.onSeeAllTap,
    this.onCourseTap,
    this.onBookmarkTap,
  });

  final List<CourseModel> courses;
  final List<String> categories;
  final String selectedCategory;

  final ValueChanged<String>? onCategorySelected;
  final VoidCallback? onSeeAllTap;
  final ValueChanged<CourseModel>? onCourseTap;
  final ValueChanged<CourseModel>? onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: AppStrings.popularCourses,
          onSeeAllTap: onSeeAllTap,
        ),

        AppGap.h12,

        CourseFilterList(
          categories: categories,
          selectedCategory: selectedCategory,
          onCategorySelected: onCategorySelected,
        ),

        AppGap.h16,

        // Courses
        if (courses.isEmpty)
          const Center(child: Text(AppStrings.noCoursesYet))
        else
          SingleChildScrollView(
            // بيرجّع القائمة لأولها لما يتغير الفلتر
            key: ValueKey(selectedCategory),
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12.w,
              children: [
                for (final (index, course) in courses.take(5).indexed)
                  CourseCard(
                    course: course,
                    index: index,
                    onTap: () => onCourseTap?.call(course),
                    onBookmarkTap: () => onBookmarkTap?.call(course),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
