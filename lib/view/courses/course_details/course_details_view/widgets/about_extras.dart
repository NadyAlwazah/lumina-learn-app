import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/widgets/instructor/instructor_card.dart';
import 'package:lumina/core/widgets/review/student_review_card.dart';
import 'package:lumina/core/widgets/section_title.dart';
import 'package:lumina/view/courses/course_details/course_details_controller/course_details_controller.dart';
import 'package:lumina/view/courses/course_details/course_details_view/widgets/features_grid.dart';


class AboutExtras extends GetView<CourseDetailsController> {
  const AboutExtras({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final instructor = controller.course.value.instructor;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (instructor != null) ...[
            AppGap.h24,
            const SectionTitle(title: AppStrings.instructor),
            AppGap.h12,
            InstructorCard(
              image: instructor.avatarUrl,
              name: instructor.name,
              subtitle: '${instructor.jobTitle} • ${instructor.coursesCount} ${AppStrings.courses}',
              onMessage: controller.messageInstructor,
            ),
          ],
          AppGap.h24,
          const SectionTitle(title: AppStrings.whatYouGet),
          AppGap.h12,
          FeaturesGrid(features: controller.features),
          if (controller.reviews.isNotEmpty) ...[
            AppGap.h16,
            SectionTitle(
              title: AppStrings.studentReviews,
              actionText: AppStrings.seeAll,
              onAction: controller.seeAllReviews,
            ),
            AppGap.h8,
            for (final review in controller.reviews.take(1))
              StudentReviewCard(
                avatar: review.avatar,
                name: review.name,
                date: review.date,
                comment: review.comment,
                rating: review.rating,
              ),
          ],
        ],
      );
    });
  }
}
