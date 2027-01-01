import 'package:get/get.dart';
import 'package:lumina/view/notification/notification_controller/notification_controller.dart';

class NotificationSettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NotificationController>(
      () => NotificationController(),
    );
  }
}