import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/view/home/home_view/widgets/course_filter_chip.dart';

class CourseFilterList extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final ValueChanged<String>? onCategorySelected;

  const CourseFilterList({
    super.key,
    required this.categories,
    required this.selectedCategory,
    this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, _) => AppGap.w8,
        itemBuilder: (context, index) {
          final category = categories[index];

          return CourseFilterChip(
            label: category,
            isSelected: selectedCategory == category,
            onTap: () => onCategorySelected?.call(category),
          );
        },
      ),
    );
  }
}
