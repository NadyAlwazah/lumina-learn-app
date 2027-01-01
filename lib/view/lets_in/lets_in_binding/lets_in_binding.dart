import 'package:get/get.dart';
import 'package:lumina/view/lets_in/lets_in_controller/lets_in_controller.dart';

class LetsInBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(LetsInController());
  }
}
