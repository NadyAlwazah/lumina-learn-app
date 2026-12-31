import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/widgets/app_segmented_tab_bar/circle_icon_button.dart';
import 'package:get/get.dart';
import 'package:lumina/view/courses/course_details/course_details_controller/course_details_controller.dart';
import 'package:lumina/view/courses/course_details/course_details_view/widgets/course_header_image.dart';
import 'package:lumina/view/courses/course_details/course_details_view/widgets/course_info_card.dart';
import 'package:lumina/view/courses/course_details/course_details_view/widgets/enroll_bar.dart';

class CourseDetailsView extends GetView<CourseDetailsController> {
  const CourseDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top + 8.h;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Obx(() {
        final course = controller.course.value;

        return SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 24.h),
          child: Stack(
            children: [
              CourseHeaderImage(image: course.imageUrl, height: 240.h),
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 208.h, 20.w, 0),
                child: CourseInfoCard(course: course),
              ),
              Positioned(
                top: 208.h - 24.r,
                right: 41.w,
                child: Container(
                  padding: EdgeInsets.all(4.r),
                  decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                  child: CircleIconButton(
                    icon: Icons.play_arrow_rounded,
                    gradient: AppGradients.buttonGradient,
                    iconColor: AppColors.white,
                    onTap: controller.playPreview,
                  ),
                ),
              ),
              Positioned(
                top: top,
                left: 20.w,
                child: CircleIconButton(icon: Icons.arrow_back, onTap: Get.back),
              ),
              Positioned(
                top: top,
                right: 20.w,
                child: CircleIconButton(
                  icon: course.isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                  iconColor: AppColors.secondary,
                  onTap: controller.toggleBookmark,
                ),
              ),
            ],
          ),
        );
      }),
      bottomNavigationBar: Obx(() {
        return EnrollBar(
          price: controller.priceLabel,
          isLoading: controller.isEnrolling.value,
          onPressed: controller.enroll,
        );
      }),
    );
  }
}
