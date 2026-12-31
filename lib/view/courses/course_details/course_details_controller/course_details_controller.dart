import 'package:get/get.dart';
import 'package:lumina/core/constants/app_images.dart';
import 'package:lumina/models/course_model.dart';
import 'package:lumina/view/courses/course_details/course_section_model.dart';


class CourseDetailsController extends GetxController {
  /// القيم الافتراضية مطابقة للتصميم.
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
    // مو ظاهر بالتصميم (تبويب About)
    description: 'Learn how to organize clear and consistent visual systems.',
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

  final selectedTab = 1.obs;
  final isEnrolling = false.obs;

  String get priceLabel {
    final price = course.value.price;
    return '\$${price.toStringAsFixed(price % 1 == 0 ? 0 : 2)}';
  }

  void changeTab(int index) => selectedTab.value = index;

  void toggleBookmark() => course.value = course.value.copyWith(
    isBookmarked: !course.value.isBookmarked,
  );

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
