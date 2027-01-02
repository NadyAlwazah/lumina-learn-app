import 'package:get/get.dart';
import 'package:lumina/view/courses/mentors/controller/mentors_controller.dart';

class MentorsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MentorsController());
  }
}
