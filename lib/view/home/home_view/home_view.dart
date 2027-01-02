import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/routes/app_routes.dart';
import 'package:lumina/view/home/controller/home_controller.dart';
import 'package:lumina/view/home/home_view/widgets/categories_section.dart';
import 'package:lumina/core/widgets/custom_search_bar.dart';
import 'package:lumina/view/home/home_view/widgets/home_header.dart';
import 'package:lumina/view/home/home_view/widgets/popular_courses_section.dart';
import 'package:lumina/view/home/home_view/widgets/special_offer_banner.dart';
import 'package:lumina/view/home/home_view/widgets/top_mentors_section.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: AppPadding.defaultPaddingScreen,
        child: CustomScrollView(
          slivers: [
            SliverList(
              delegate: SliverChildListDelegate([
                AppGap.h8,
                HomeHeader(
                  userName: 'Ronald A. Martin',
                  onNotificationTap: () {},
                ),

                AppGap.h12,

                CustomSearchBar(
                  type: SearchBarType.filter,
                  onActionPressed: () {},
                ),

                AppGap.h24,

                const SpecialOfferBanner(),

                AppGap.h24,

                Obx(
                  () => CategoriesSection(
                    categories: controller.categories.toList(),
                    selectedIndex: controller.selectedCategoryIndex.value,
                    onCategoryTap: controller.selectCategory,
                    onSeeAllTap: controller.onSeeAllCategories,
                  ),
                ),

                AppGap.h24,

                Obx(
                  () => PopularCoursesSection(
                    courses: controller.filteredCourses,
                    categories: controller.courseCategories,
                    selectedCategory: controller.selectedCourseCategory.value,

                    onCategorySelected: controller.selectCourseCategory,

                    onCourseTap: (course) {
                      Get.toNamed(AppRoutes.kCourseDetails, arguments: course.id);
                    },

                    onBookmarkTap: controller.toggleCourseBookmark,

                    onSeeAllTap: () {
                      Get.toNamed(AppRoutes.kPopularCourses);
                    },
                  ),
                ),

                AppGap.h24,

                Obx(
                  () => TopMentorsSection(
                    mentors: controller.topMentors.toList(),
                    onMentorTap: (mentor) {},
                    onSeeAllTap: () {
                      Get.toNamed(AppRoutes.kMentors);
                    },
                  ),
                ),

                AppGap.h32,
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
