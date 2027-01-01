import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lumina/core/services/storage_manager/storage_service.dart';

class ProfileController extends GetxController {
  final StorageService storage = Get.find<StorageService>();
  final Rxn<File> selectedImage = Rxn<File>();

final ImagePicker picker = ImagePicker();

Future<void> pickImage() async {
  final XFile? image = await picker.pickImage(
    source: ImageSource.gallery,
  );

  if (image != null) {
    selectedImage.value = File(image.path);
  }
}

  final userName = ''.obs;
  final userEmail = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  void loadUserData() {
    userName.value = storage.read<String>('user_name') ?? '';
    userEmail.value = storage.read<String>('user_email') ?? '';
  }
}