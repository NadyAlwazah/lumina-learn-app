import 'package:get/get.dart';

class NotificationController extends GetxController {
  final RxBool specialOffers = true.obs;
  final RxBool sound = true.obs;
  final RxBool vibrate = false.obs;
  final RxBool general = true.obs;
  final RxBool promo = false.obs;
  final RxBool payment = true.obs;
  final RxBool updates = true.obs;
  final RxBool newService = false.obs;
  final RxBool newAvailable = false.obs;
}