
import 'package:get/get.dart';
import 'package:lumina/core/services/storage_manager/storage_service.dart';


class SecurityController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  // Storage Keys
  static const String rememberMeKey = 'remember_me';
  static const String biometricIdKey = 'biometric_id';
  static const String faceIdKey = 'face_id';

  // Observable States
  final RxBool rememberMe = true.obs;
  final RxBool biometricId = true.obs;
  final RxBool faceId = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadSecuritySettings();
  }

  // Load saved settings
  void loadSecuritySettings() {
    rememberMe.value =
        _storage.read<bool>(rememberMeKey) ?? true;

    biometricId.value =
        _storage.read<bool>(biometricIdKey) ?? true;

    faceId.value =
        _storage.read<bool>(faceIdKey) ?? false;
  }

  // Update Remember Me
  Future<void> toggleRememberMe(bool value) async {
    rememberMe.value = value;
    await _storage.write(rememberMeKey, value);
  }

  // Update Biometric ID
  Future<void> toggleBiometricId(bool value) async {
    biometricId.value = value;
    await _storage.write(biometricIdKey, value);
  }

  // Update Face ID
  Future<void> toggleFaceId(bool value) async {
    faceId.value = value;
    await _storage.write(faceIdKey, value);
  }
}
