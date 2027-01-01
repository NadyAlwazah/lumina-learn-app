import 'package:get/get.dart';
import 'package:lumina/view/auth/password_section/verify_forget_password_section/verify_forget_password_controller/verify_forgot_password_controller.dart';

class VerifyForgotPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VerifyForgotPasswordController>(
      () => VerifyForgotPasswordController(),
    );
  }
}
