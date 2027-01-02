import 'package:get/get.dart';
import 'package:lumina/view/payment_options/payment_option_controller/payment_options_controller.dart';

class PaymentMethodBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PaymentMethodController>(() => PaymentMethodController());
  }
}
