import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:get/get.dart';
import 'package:lumina/core/widgets/app_segmented_tab_bar/app_segmented_tab_bar.dart';
import 'package:lumina/models/course_model.dart';
import 'package:lumina/view/courses/course_details/course_details_controller/course_details_controller.dart';
import 'package:lumina/view/courses/course_details/course_details_view/widgets/category_tag.dart';
import 'package:lumina/view/courses/course_details/course_details_view/widgets/course_stats_row.dart';
import 'package:lumina/view/courses/course_details/course_details_view/widgets/curriculum_list.dart';
import 'package:lumina/view/courses/course_details/course_details_view/widgets/rating_badge.dart';


class CourseInfoCard extends GetView<CourseDetailsController> {
  const CourseInfoCard({super.key, required this.course});

  final CourseModel course;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        gradient: AppGradients.cardGradient,
        borderRadius: BorderRadius.circular(AppSize.radius32),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(child: CategoryTag(label: course.category)),
              Padding(
                padding: EdgeInsets.only(right: 28.w),
                child: RatingBadge(rating: course.rating),
              ),
            ],
          ),
          AppGap.h12,
          Text(
            course.title,
            style: Styles.textStylePlayfair(fontSize: Styles.s24, height: 1.4),
          ),
          AppGap.h12,
          Divider(height: 1.h, color: AppColors.border),
          AppGap.h8,
          CourseStatsRow(
            lessonsCount: course.lessonsCount,
            hours: course.hours,
            price: controller.priceLabel,
          ),
          AppGap.h16,
          Obx(() {
            final tab = controller.selectedTab.value;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppSegmentedTabBar(
                  tabs: const [AppStrings.about, AppStrings.curriculum],
                  selectedIndex: tab,
                  onChanged: controller.changeTab,
                ),
                AppGap.h12,
                if (tab == 0)
                  Text(course.description, style: Styles.textStyleAlata())
                else
                  CurriculumList(
                    sections: controller.sections.toList(),
                    onLessonTap: controller.openLesson,
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
