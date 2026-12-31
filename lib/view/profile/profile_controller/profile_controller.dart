import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lumina/core/services/storage_manager/storage_service.dart';

class ProfileController extends GetxController {
  final StorageService storage = Get.find<StorageService>();
  final Rxn<File> selectedImage = Rxn<File>();
  // Form Key
final formKey = GlobalKey<FormState>();

// Text Editing Controllers
final firstNameController =
    TextEditingController(text: 'James');

final lastNameController =
    TextEditingController(text: 'Hernandez');

final birthDateController =
    TextEditingController(text: '15/05/2003');

final phoneController =
    TextEditingController(text: '0999999999');

final emailController =
    TextEditingController(text: 'hernandez.redial@gmail.com');

final roleController =
    TextEditingController(text: 'Student');

// Gender
final RxString gender = 'Male'.obs;
final RxString firstName = 'James'.obs;
final RxString lastName = 'Hernandez'.obs;
final RxString birthDate = '15/05/2003'.obs;
final RxString phoneNumber = '0999999999'.obs;
final RxString email = 'hernandez.redial@gmail.com'.obs;
final RxString role = 'Student'.obs;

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
  void updateProfile() {
  if (formKey.currentState!.validate()) {

    firstName.value = firstNameController.text.trim();
    lastName.value = lastNameController.text.trim();
    birthDate.value = birthDateController.text.trim();
    phoneNumber.value = phoneController.text.trim();
    email.value = emailController.text.trim();
    role.value = roleController.text.trim();

    Get.snackbar(
      'Success',
      'Profile updated successfully',
    );
  }
}
@override
void onClose() {
  firstNameController.dispose();
  lastNameController.dispose();
  birthDateController.dispose();
  phoneController.dispose();
  emailController.dispose();
  roleController.dispose();

  super.onClose();
}
}