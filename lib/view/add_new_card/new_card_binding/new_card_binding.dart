import 'package:get/get.dart';
import 'package:lumina/view/add_new_card/new_card_controlller/add_new_card_controller.dart';

class AddNewCardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddNewCardController>(
      () => AddNewCardController(),
    );
  }
}