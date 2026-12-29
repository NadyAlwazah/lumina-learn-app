import 'package:get/get.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_controller/bottom_bar_controller.dart';

class BottomBarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottomBarController>(() => BottomBarController());
  }
}
