import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_images.dart';
import 'package:lumina/models/course_model.dart';
import 'package:lumina/models/instructor_model.dart';
import 'package:lumina/view/home/model/offer_model.dart';

class HomeController extends GetxController {
  // Offers
  final PageController offerPageController = PageController();

  final RxInt currentOfferPage = 0.obs;

  final List<OfferModel> offers = const [
    OfferModel(
      discount: '25% OFF',
      title: "Today's Special",
      description:
          'Get a Discount for Every Course Order only Valid for Today!',
    ),
    OfferModel(
      discount: '30% OFF',
      title: 'Weekend Special',
      description: 'Enjoy Special Discounts on Selected Courses!',
    ),

    OfferModel(
      discount: '40% OFF*',
      title: 'Learning Festival',
      description: 'Upgrade Your Skills with Exclusive Course Offers!',
    ),
    OfferModel(
      discount: '50% OFF*',
      title: 'Weekend Special',
      description: 'Enjoy Special Discounts on Selected Courses!',
    ),
    OfferModel(
      discount: '60% OFF*',
      title: "Today's Special",
      description:
          'Get a Discount for Every Course Order only Valid for Today!',
    ),
  ];

  void onOfferPageChanged(int index) {
    currentOfferPage.value = index;
  }

  @override
  void onClose() {
    offerPageController.dispose();
    super.onClose();
  }

  // Categories
  final RxInt selectedCategoryIndex = 0.obs;

  final RxList<String> categories = <String>[
    '3D Design',
    'Arts & Humanities',
    'Graphic Design',
    'Business',
    'Marketing',
  ].obs;

  void selectCategory(int index) {
    selectedCategoryIndex.value = index;
  }

  void onCategoryTap(String category) {}

  void onSeeAllCategories() {}

  ///popular Courses
  final RxList<CourseModel> courses = <CourseModel>[
    const CourseModel(
      id: '1',
      title: 'Graphic Design Advanced',
      category: 'Graphic Design',
      imageUrl: AppImages.graphicDesignAdvanced,
      price: 28,
      oldPrice: 42,
      rating: 4.2,
      studentsCount: 7830,
    ),
    const CourseModel(
      id: '2',
      title: '3D Design Fundamentals',
      category: '3D Design',
      imageUrl: '',
      price: 42,
      oldPrice: 30,
      rating: 4.8,
      studentsCount: 5420,
    ),
  ].obs;

  final RxString selectedCourseCategory = 'All'.obs;

  final List<String> courseCategories = const [
    'All',
    'Graphic Design',
    '3D Design',
    'Arts & Humanities',
  ];

  void selectCourseCategory(String category) {
    selectedCourseCategory.value = category;
  }

  List<CourseModel> get filteredCourses {
    if (selectedCourseCategory.value == 'All') {
      return courses.toList();
    }

    return courses
        .where((course) => course.category == selectedCourseCategory.value)
        .toList();
  }

  void toggleCourseBookmark(CourseModel course) {
    final index = courses.indexWhere((item) => item.id == course.id);

    if (index == -1) return;

    courses[index] = course.copyWith(isBookmarked: !course.isBookmarked);
  }

  ///
  final RxList<InstructorModel> topMentors = <InstructorModel>[
    const InstructorModel(
      id: '1',
      name: 'Branden',
      avatarUrl: 'assets/images/mentor.png',
      jobTitle: "",
    ),
    const InstructorModel(id: '2', name: 'Marie', avatarUrl: '', jobTitle: ""),
    const InstructorModel(
      id: '3',
      name: 'Gregory',
      avatarUrl: '',
      jobTitle: "",
    ),
    const InstructorModel(id: '4', name: 'Sandra', avatarUrl: '', jobTitle: ""),
    const InstructorModel(
      id: '5',
      name: 'Branden',
      avatarUrl: 'assets/images/mentor.png',
      jobTitle: "",
    ),
  ].obs;
}
