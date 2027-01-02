import 'package:get/get.dart';
import 'package:lumina/view/payment_options/payment_options_model/payment_options_model.dart';

/// Controller: البيانات والحالة والمنطق
class PaymentMethodController extends GetxController {
  final List<PaymentMethodModel> methods = const [
    PaymentMethodModel(title: 'PayPal'),
    PaymentMethodModel(title: 'Google Pay'),
    PaymentMethodModel(title: 'Apple Pay'),
    PaymentMethodModel(title: 'Visa ending in 3054', subtitle: 'Expires 09/28'),
  ];

  /// -1 يعني ما في اختيار
  final RxInt selectedIndex = (-1).obs;

  void select(int index) => selectedIndex.value = index;

  PaymentMethodModel? get selectedMethod =>
      selectedIndex.value == -1 ? null : methods[selectedIndex.value];
}
