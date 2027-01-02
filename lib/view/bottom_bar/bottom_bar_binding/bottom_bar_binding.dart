import 'package:get/get.dart';
import 'package:lumina/view/bottom_bar/bottom_bar_controller/bottom_bar_controller.dart';
import 'package:lumina/view/home/binding/home_binding.dart';
import 'package:lumina/view/profile/profile_binding/profile_binding.dart';
import 'package:lumina/view/wallet/wallet_binding/wallet_binding.dart';

class BottomBarBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottomBarController>(() => BottomBarController());
    HomeBinding().dependencies();
    ProfileBinding().dependencies();
    TransactionsBinding().dependencies();
  }
}
