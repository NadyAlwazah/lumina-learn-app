import 'package:get/get.dart';
import 'package:lumina/core/services/storage_manager/storage_service.dart';

class InitializeBinding extends Bindings {
  @override
  void dependencies() {}

  static Future<void> init() async {
    await Get.putAsync(() => StorageService().init(), permanent: true);
  }
}
