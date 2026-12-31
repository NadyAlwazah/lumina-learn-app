
import 'package:get/get.dart';
import 'package:lumina/view/transaction/transaction_controller/transactions_controller.dart';

class TransactionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TransactionsController>(
      () => TransactionsController(),
    );
  }
}
