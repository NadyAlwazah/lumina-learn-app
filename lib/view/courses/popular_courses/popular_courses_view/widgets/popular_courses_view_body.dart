import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/view/courses/popular_courses/controller/popular_courses_controller.dart';
import 'package:lumina/view/courses/popular_courses/popular_courses_view/widgets/popular_course_list.dart';
import 'package:lumina/view/home/home_view/widgets/course_filter_list.dart';
import 'package:lumina/core/widgets/custom_search_bar.dart';

class PopularCoursesViewBody extends GetView<PopularCoursesController> {
  const PopularCoursesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppPadding.defaultPaddingScreen,
      child: CustomScrollView(
        slivers: [
          Obx(
            () => SliverToBoxAdapter(
              child: controller.isSearching.value
                  ? CustomSearchBar(
                      type: SearchBarType.filter,
                      controller: controller.textController,
                      onChanged: (v) => controller.searchQuery.value = v,
                      onActionPressed: () {}, // لاحقاً للفلترة
                    )
                  : Obx(
                      () => CourseFilterList(
                        categories: controller.home.courseCategories,
                        selectedCategory:
                            controller.home.selectedCourseCategory.value,
                        onCategorySelected:
                            controller.home.selectCourseCategory,
                      ),
                    ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          Obx(() {
            final query = controller.searchQuery.value;
            if (!controller.isSearching.value || query.isEmpty) {
              return const SliverToBoxAdapter(child: SizedBox.shrink());
            }
            return SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '${AppStrings.resultsFor} ',
                              style: Styles.textStyleAlata(
                                color: AppColors.textSecondary,
                              ),
                            ),
                            TextSpan(
                              text: '“$query”',
                              style: Styles.textStyleAlata(
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      AppStrings.mostPopular,
                      style: Styles.textStyleAlata(color: AppColors.secondary),
                    ),
                  ],
                ),
              ),
            );
          }),

          Obx(
            () => PopularCourseList(
              courses: controller.visibleCourses,
              onBookmarkTap: controller.home.toggleCourseBookmark,
            ),
          ),
        ],
      ),
    );
  }
}
