import 'package:get/get.dart';
import 'package:lumina/view/courses/popular_courses/controller/popular_courses_controller.dart';

class PopularCoursesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PopularCoursesController());
  }
}
