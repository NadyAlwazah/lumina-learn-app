import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_colors.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/app_images.dart';
import 'package:lumina/models/course_model.dart';
import 'package:lumina/models/instructor_model.dart';
import 'package:lumina/view/courses/course_details/course_details_model/course_section_model.dart';
import 'package:lumina/view/courses/course_details/course_details_model/course_ui_models.dart';


class CourseDetailsController extends GetxController {
  
  final course = const CourseModel(
    id: '1',
    title: 'Design Principles: Organizing Visual Systems',
    category: 'Graphic Design',
    imageUrl: AppImages.graphicDesignAdvanced,
    price: 28,
    rating: 4.8,
    lessonsCount: 21,
    hours: 42,
    isBookmarked: true,
    description:
        'Master Swiss grid proportions, typographic hierarchy, and color contrast to craft portfolio-ready editorial and digital layouts from scratch.\n\n'
        'You will build three complete brand and interface case studies with weekly mentor feedback and downloadable Figma templates.',
    critiquesCount: 12,
    allDevices: true,
    hasCertificate: true,
    instructor: InstructorModel(
      id: '1',
      name: 'William S. Cunningham',
      jobTitle: 'Principal Designer',
      avatarUrl: AppImages.instructorAvatar,
      coursesCount: 12,
    ),
  ).obs;

  final sections = <CourseSection>[
    const CourseSection(
      title: 'Introduction',
      lessons: [
        Lesson(
          id: '1',
          title: 'Visual Hierarchy & Rhythm',
          minutes: 15,
          status: LessonStatus.completed,
        ),
        Lesson(
          id: '2',
          title: 'Setting Up Modular Grids',
          minutes: 10,
          status: LessonStatus.available,
        ),
      ],
    ),
    const CourseSection(
      title: 'Color Systems',
      lessons: [
        Lesson(id: '3', title: 'Contrast & Color Roles', minutes: 18),
      ],
    ),
  ].obs;

  final reviews = <ReviewUi>[
    const ReviewUi(
      name: 'Martha E. Thompson',
      date: '2 weeks ago',
      comment:
          'The grid breakdowns completely changed how I structure editorial layouts. Every critique gave me clear, actionable feedback.',
      rating: 4.9,
      avatar: AppImages.reviewerAvatar,
    ),
  ].obs;

  
  final includedLessons = 25.obs;

  List<CourseFeature> get features => [
    CourseFeature(
      icon: Icons.menu_book_outlined,
      label: '${includedLessons.value} ${AppStrings.lessons}',
      color: AppColors.primary,
      background: AppColors.gradientMint,
    ),
    if (course.value.allDevices)
      const CourseFeature(
        icon: Icons.devices,
        label: AppStrings.allDevices,
        color: AppColors.secondary,
        background: AppColors.gradientBlue,
      ),
    if (course.value.critiquesCount > 0)
      CourseFeature(
        icon: Icons.quiz_outlined,
        label: '${course.value.critiquesCount} ${AppStrings.critiques}',
        color: AppColors.primary,
        background: AppColors.gradientLightGreen,
      ),
    if (course.value.hasCertificate)
      const CourseFeature(
        icon: Icons.workspace_premium_outlined,
        label: AppStrings.certificate,
        color: AppColors.secondary,
        background: AppColors.gradientBlue,
      ),
  ];

  final selectedTab = 0.obs;
  final isEnrolling = false.obs;

  String get priceLabel {
    final price = course.value.price;
    return '\$${price.toStringAsFixed(price % 1 == 0 ? 0 : 2)}';
  }

  void changeTab(int index) => selectedTab.value = index;

  void toggleBookmark() => course.value = course.value.copyWith(
    isBookmarked: !course.value.isBookmarked,
  );
  
  void loadCourseDetails(String courseId) {
    // ToDo : Load course details from API or database using the courseId
  }

  void messageInstructor() {
    // TODO: فتح المحادثة
  }

  void seeAllReviews() {
    // TODO: صفحة كل التقييمات
  }

  void openLesson(Lesson lesson) {
    if (lesson.status == LessonStatus.locked) return;
    // TODO: فتح الدرس
  }

  void playPreview() {
    // TODO: تشغيل course.value.previewVideoUrl
  }

  Future<void> enroll() async {
    // TODO: منطق التسجيل
  }
}
