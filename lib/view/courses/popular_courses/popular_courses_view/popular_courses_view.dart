import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/circle_icon.dart';
import 'package:lumina/core/widgets/custom_app_bar.dart';
import 'package:lumina/core/widgets/custom_botton/custom_button.dart';
import 'package:lumina/view/courses/popular_courses/controller/popular_courses_controller.dart';
import 'package:lumina/view/courses/popular_courses/popular_courses_view/widgets/popular_courses_view_body.dart';

class PopularCoursesView extends GetView<PopularCoursesController> {
  const PopularCoursesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => PopScope(
        // زر الرجوع يغلق البحث أولاً
        canPop: !controller.isSearching.value,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop && controller.isSearching.value) {
            controller.closeSearch();
          }
        },
        child: Scaffold(
          appBar: CustomAppBar(
            onBackPressed: () => Navigator.maybePop(context),
            title: AppStrings.popularCourses,
            leadingPaddingLeft: 20,
            titleStyle: Styles.textStylePlayfair(fontSize: 24),
            actions: [
              Padding(
                padding: EdgeInsets.only(right: AppSize.s20),
                child: Obx(
                  () => controller.isSearching.value
                      ? CustomButton(
                          text:
                              '${controller.visibleCourses.length} ${AppStrings.found}',
                          onPressed: null,
                          isExpanded: false,
                          backgroundColor: AppColors.gradientMint,
                          textColor: AppColors.primary,
                          minHeight: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          textStyle: Styles.textStyleAlata(
                            color: AppColors.primary,
                          ),
                        )
                      : CircleIcon(
                          backgroundColor: Colors.white,
                          borderColor: AppColors.border,
                          onPressed: controller.openSearch,
                          child: Icon(Icons.search, size: AppSize.icon18),
                        ),
                ),
              ),
            ],
          ),
          body: const PopularCoursesViewBody(),
        ),
      ),
    );
  }
}
