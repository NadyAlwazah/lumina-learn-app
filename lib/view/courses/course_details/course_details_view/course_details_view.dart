import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_size.dart';
import 'package:lumina/core/widgets/circle_icon.dart';
import 'package:lumina/view/courses/course_details/course_details_controller/course_details_controller.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/widgets/custom_image.dart';
import 'package:lumina/view/courses/course_details/course_details_view/widgets/about_extras.dart';
import 'package:lumina/view/courses/course_details/course_details_view/widgets/course_info_card.dart';
import 'package:lumina/view/courses/course_details/course_details_view/widgets/enroll_bar.dart';

class CourseDetailsView extends GetView<CourseDetailsController> {
  final String courseId;
  CourseDetailsView({super.key, required this.courseId}) {
    controller.loadCourseDetails(courseId);
  }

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
              CustomImage(course.imageUrl, width: double.infinity, height: 240.h),
              Padding(
                padding: EdgeInsets.only(top: 208.h - 24.r),
                child: Center(
                  
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: Padding(
                      padding: AppPadding.defaultPaddingScreen,
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(top: 24.r),
                                child: CourseInfoCard(course: course),
                              ),
                              Positioned(
                                top: 0,
                                right: 20.w,
                                child: Container(
                                  padding: EdgeInsets.all(4.r),
                                  decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                                  child: CircleIcon(
  
  
  gradient: AppGradients.buttonGradient,
  iconColor: AppColors.white,
  onPressed: controller.playPreview,
  child:  Icon(
    Icons.play_arrow_rounded,
    size: AppSize.icon18,
  ),
),
                                ),
                              ),
                            ],
                          ),
                          Obx(() => controller.selectedTab.value == 0
                              ? const AboutExtras()
                              : const SizedBox.shrink()),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: top,
                left: 20.w,
                child: CircleIcon(
  
  
  onPressed: Get.back,
  child:  Icon(
    Icons.arrow_back,
    size: AppSize.icon18,
  ),
),
              ),
              Positioned(
                top: top,
                right: 20.w,
                child: CircleIcon(
  
  iconColor: AppColors.secondary,
  onPressed: controller.toggleBookmark,
  child: Icon(
    course.isBookmarked ? Icons.bookmark : Icons.bookmark_border,
    size: AppSize.icon18,
  ),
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
