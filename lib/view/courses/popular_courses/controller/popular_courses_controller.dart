import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/models/course_model.dart';
import 'package:lumina/view/home/controller/home_controller.dart';

class PopularCoursesController extends GetxController {
  final HomeController home = Get.find<HomeController>();
  final textController = TextEditingController();

  final isSearching = false.obs;
  final searchQuery = ''.obs;

  List<CourseModel> get visibleCourses {
    if (!isSearching.value) return home.filteredCourses;

    final query = searchQuery.value.trim().toLowerCase();
    return home.courses
        .where(
          (c) =>
              c.title.toLowerCase().contains(query) ||
              c.category.toLowerCase().contains(query),
        )
        .toList();
  }

  void openSearch() => isSearching.value = true;

  void closeSearch() {
    textController.clear();
    searchQuery.value = '';
    isSearching.value = false;
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
  }
}
